#!/bin/bash
# 文件：/opt/pg_scripts/pg_health_check.sh
# 功能：检查连接、磁盘空间、复制延迟、长事务
# 用法：由 crontab 每5分钟执行

set -euo pipefail

PGHOST="10.0.1.10"
PGPORT="5432"
PGUSER="dba_monitor"
DATABASE="techtrade"
LOG_FILE="/var/log/pg_health_check.log"
WARN_DISK_PERCENT=85
CRITICAL_DISK_PERCENT=95
WARN_REPLICATION_SEC=30
CRITICAL_REPLICATION_SEC=120

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >> "$LOG_FILE"
}

alert() {
    local level="$1"
    local message="$2"
    log "[${level}] ${message}"
    # 告警通知（按级别区分）
    echo "[${level}] ${message}" | mail -s "TechTrade ${level}: ${message}" \
        dba-team@example.com
}

# 检查1：数据库连接
if ! pg_isready -h "$PGHOST" -p "$PGPORT" -q; then
    alert "CRITICAL" "数据库连接失败 ${PGHOST}:${PGPORT}"
    exit 1
fi

# 检查2：磁盘空间
DISK_PERCENT=$(df "$PGHOST:$PGPORT" 2>/dev/null | awk 'NR==2{print $5}' | tr -d '%')
# 如果上面取不到远程磁盘，改用本地 PGDATA 路径
if [ -z "$DISK_PERCENT" ]; then
    DISK_PERCENT=$(df /data/postgresql | awk 'NR==2{print $5}' | tr -d '%')
fi

if [ "$DISK_PERCENT" -ge "$CRITICAL_DISK_PERCENT" ]; then
    alert "CRITICAL" "磁盘使用率 ${DISK_PERCENT}% 超过阈值 ${CRITICAL_DISK_PERCENT}%"
elif [ "$DISK_PERCENT" -ge "$WARN_DISK_PERCENT" ]; then
    alert "WARNING" "磁盘使用率 ${DISK_PERCENT}% 超过阈值 ${WARN_DISK_PERCENT}%"
fi

# 检查3：复制延迟（只在主库上运行）
REPLICATION_LAG=$(psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d "$DATABASE" \
    -t -A -c "
    SELECT COALESCE(
        EXTRACT(EPOCH FROM now() - pg_last_xact_replay_timestamp())::int,
        0
    )
    FROM pg_stat_replication
    LIMIT 1;
" 2>/dev/null || echo "0")

if [ "$REPLICATION_LAG" -ge "$CRITICAL_REPLICATION_SEC" ]; then
    alert "CRITICAL" "复制延迟 ${REPLICATION_LAG}秒 超过阈值 ${CRITICAL_REPLICATION_SEC}秒"
elif [ "$REPLICATION_LAG" -ge "$WARN_REPLICATION_SEC" ]; then
    alert "WARNING" "复制延迟 ${REPLICATION_LAG}秒 超过阈值 ${WARN_REPLICATION_SEC}秒"
fi

# 检查4：长事务检测
LONG_TXNS=$(psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d "$DATABASE" \
    -t -A -c "
    SELECT count(*)
    FROM pg_stat_activity
    WHERE state = 'idle in transaction'
      AND now() - state_change > interval '10 minutes';
" 2>/dev/null || echo "0")

if [ "$LONG_TXNS" -gt 0 ]; then
    alert "WARNING" "发现 ${LONG_TXNS} 个超过10分钟的空闲事务"
fi

log "健康检查通过"