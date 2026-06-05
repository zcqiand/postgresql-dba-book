# 40.5-c: 执行完整容灾演练
# 保存为文件: /opt/scripts/dr_drill_full.sh

#!/bin/bash
echo "=== TechTrade 交易系统容灾演练 ==="
echo "开始时间: $(date)"

# 1. 记录演练前状态
echo "[1/5] 记录基准状态..."
RECORD_COUNT=$(psql -h 172.16.1.30 -U postgres -d tradb -t -c "SELECT COUNT(*) FROM trade_transactions WHERE created_at > NOW() - INTERVAL '10 minutes'" 2>/dev/null | tr -d ' ')
echo "过去10分钟交易数: $RECORD_COUNT"

# 2. 注入故障
echo "[2/5] 注入故障（模拟主库宕机）..."
ssh postgres@172.16.1.30 "sudo pg_ctl stop -D /var/lib/postgresql/18/main -t 5 -m fast" 2>/dev/null || true

# 3. 等待切换
echo "[3/5] 等待自动切换（最多60秒）..."
for i in {1..60}; do
    if pg_isready -h 172.16.1.42 -U postgres -d tradb -q 2>/dev/null; then
        echo "新主库已就绪，耗时: ${i} 秒"
        break
    fi
    sleep 1
done

# 4. 验证业务连续性
echo "[4/5] 验证业务连续性..."
NEW_RECORD_COUNT=$(psql -h 172.16.1.42 -U postgres -d tradb -t -c "SELECT COUNT(*) FROM trade_transactions" 2>/dev/null | tr -d ' ')
echo "新主库交易总数: $NEW_RECORD_COUNT"

# 5. 恢复主库
echo "[5/5] 恢复原主库..."
ssh postgres@172.16.1.30 "sudo pg_ctl start -D /var/lib/postgresql/18/main -w" 2>/dev/null

echo "演练结束: $(date)"
echo "请检查 /var/log/dr_drill.log 获取详细报告"