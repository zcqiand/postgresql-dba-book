# 40.4-a: 容灾演练完整脚本
#!/bin/bash
# 文件: dr_drill.sh
# 执行前请务必在测试环境验证！

set -e

LOG_FILE="/var/log/dr_drill_$(date +%Y%m%d_%H%M%S).log"
DR_TARGET_HOST="172.16.1.42"
DR_DB_PORT="5432"
RPO_THRESHOLD_MINUTES=5
RTO_THRESHOLD_SECONDS=60

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "===== 容灾演练开始 ====="

# 阶段 1: 记录基准状态
log "阶段1: 记录基准状态"
PRIMARY_STATUS=$(psql -h localhost -U postgres -d tradb -t -c "SELECT 1" 2>/dev/null && echo "OK" || echo "FAIL")
log "主库连接状态: $PRIMARY_STATUS"

BACKUP_LSN=$(psql -h localhost -U postgres -d tradb -t -c "SELECT pg_last_wal_receive_lsn()" 2>/dev/null || echo "0")
log "当前备库 LSN: $BACKUP_LSN"

# 阶段 2: 注入故障（模拟主库宕机）
log "阶段2: 注入故障 - 模拟主库宕机"
sudo -u postgres pg_ctl stop -D /var/lib/postgresql/18/main -t 5 -m fast || true
sleep 2

# 阶段 3: 观察自动切换
log "阶段3: 观察 Patroni 自动切换"
SWITCH_START=$(date +%s)

# 等待 Patroni 检测到主库故障
for i in {1..30}; do
    CURRENT_PRIMARY=$(patroni /etc/patroni/patroni.yml -l | grep "Key: member/" | head -1 || echo "")
    if [ -n "$CURRENT_PRIMARY" ]; then
        break
    fi
    sleep 1
done

# 检查新主库是否可用
NEW_PRIMARY_OK=$(psql -h $DR_TARGET_HOST -U postgres -d tradb -t -c "SELECT 1" 2>/dev/null && echo "OK" || echo "FAIL")
SWITCH_END=$(date +%s)
RTO_ACTUAL=$((SWITCH_END - SWITCH_START))

log "切换耗时: ${RTO_ACTUAL} 秒"
log "新主库连接: $NEW_PRIMARY_OK"

if [ $RTO_ACTUAL -le $RTO_THRESHOLD_SECONDS ]; then
    log "[通过] RTO 达标: ${RTO_ACTUAL}s ≤ ${RTO_THRESHOLD_SECONDS}s"
else
    log "[警告] RTO 超标: ${RTO_ACTUAL}s > ${RTO_THRESHOLD_SECONDS}s"
fi

# 阶段 4: 验证数据完整性
log "阶段4: 验证数据完整性"
DATA_LOSS_CHECK=$(psql -h $DR_TARGET_HOST -U postgres -d tradb -t -c "
    SELECT COUNT(*) FROM trade_transactions 
    WHERE created_at > NOW() - INTERVAL '${RPO_THRESHOLD_MINUTES} minutes'
" 2>/dev/null || echo "0")
log "演练期间交易数: $DATA_LOSS_CHECK"

# 阶段 5: 恢复原主库
log "阶段5: 恢复原主库作为新备库"
sudo -u postgres pg_ctl start -D /var/lib/postgresql/18/main -w

# 验证同步状态
SYNC_STATUS=$(psql -h localhost -U postgres -d tradb -t -c "
    SELECT sync_state FROM pg_stat_replication
" 2>/dev/null || echo "unknown")
log "同步状态: $SYNC_STATUS"

log "===== 容灾演练完成 ====="
log "报告已保存至: $LOG_FILE"