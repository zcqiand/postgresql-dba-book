#!/bin/bash
# 文件：/opt/pg_scripts/pg_weekly_maint.sh
# 功能：每周日凌晨执行 VACUUM ANALYZE + 日志轮转
# 注意：此脚本只执行普通 VACUUM（不锁表），VACUUM FULL 需人工确认

set -euo pipefail

PGHOST="10.0.1.10"
PGPORT="5432"
PGUSER="dba_maint"
DATABASE="techtrade"
LOG_FILE="/var/log/pg_weekly_maint.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

# 对高更新频率表执行 VACUUM ANALYZE
# 注意：普通 VACUUM 不回收磁盘空间，只是标记空间可复用
log "开始 VACUUM ANALYZE ..."

TABLES=("orders" "order_items" "inventory" "user_sessions")

for table in "${TABLES[@]}"; do
    log "VACUUM ANALYZE ${table} ..."
    if psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d "$DATABASE" \
        -c "VACUUM ANALYZE ${table};" >> "$LOG_FILE" 2>&1; then
        log "${table} 维护完成"
    else
        log "WARNING: ${table} 维护失败，不阻塞后续任务"
    fi
done

# 检查表膨胀情况（超过 50% 需要人工介入处理）
log "检查表膨胀情况 ..."
psql -h "$PGHOST" -p "$PGPORT" -U "$PGUSER" -d "$DATABASE" -c "
SELECT schemaname, relname,
       n_dead_tup,
       ROUND(n_dead_tup::numeric / NULLIF(n_live_tup + n_dead_tup, 0) * 100, 1) AS bloat_percent
FROM pg_stat_user_tables
WHERE n_dead_tup > 10000
ORDER BY n_dead_tup DESC
LIMIT 10;
" >> "$LOG_FILE"

log "每周维护完成"