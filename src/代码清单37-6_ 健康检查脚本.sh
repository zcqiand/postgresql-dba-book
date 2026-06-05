#!/bin/bash
# 健康检查脚本：用于多数据中心 PostgreSQL 健康状态监控
# 建议配合 Prometheus exporter 或 cron 使用

set -e

METRICS_FILE="/var/lib/postgresql/prometheus_metrics.txt"
PRIMARY_HOST="192.168.1.101"
STANDBY_HOST="192.168.2.101"

echo "# HELP pg_primary_up Primary PostgreSQL is up" > "$METRICS_FILE"
echo "# TYPE pg_primary_up gauge" >> "$METRICS_FILE"

echo "# HELP pg_standby_up Standby PostgreSQL is up" >> "$METRICS_FILE"
echo "# TYPE pg_standby_up gauge" >> "$METRICS_FILE"

echo "# HELP pg_replication_lag Replication lag in bytes" >> "$METRICS_FILE"
echo "# TYPE pg_replication_lag gauge" >> "$METRICS_FILE"

# 检查主库状态
if pg_isready -h "$PRIMARY_HOST" -p 5432 -U postgres -t 5 > /dev/null 2>&1; then
    echo "pg_primary_up 1" >> "$METRICS_FILE"
    
    # 获取复制延迟
    LAG=$(sudo -u postgres psql -h "$PRIMARY_HOST" -t -c "
        SELECT COALESCE(
            pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn)::bigint,
            0
        ) FROM pg_stat_replication 
        WHERE application_name = 'standby1';
    " 2>/dev/null || echo "0")
    echo "pg_replication_lag $LAG" >> "$METRICS_FILE"
else
    echo "pg_primary_up 0" >> "$METRICS_FILE"
fi

# 检查从库状态
if pg_isready -h "$STANDBY_HOST" -p 5432 -U postgres -t 5 > /dev/null 2>&1; then
    echo "pg_standby_up 1" >> "$METRICS_FILE"
else
    echo "pg_standby_up 0" >> "$METRICS_FILE"
fi

echo "健康检查完成"