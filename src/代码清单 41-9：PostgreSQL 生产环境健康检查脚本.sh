
#!/bin/bash
# PostgreSQL 18 生产环境健康检查脚本
# 保存为 /opt/scripts/pg_health_check.sh
# 使用方法：bash pg_health_check.sh

set -e

echo "=========================================="
echo "PostgreSQL 18 生产环境健康检查"
echo "检查时间：$(date '+%Y-%m-%d %H:%M:%S')"
echo "=========================================="

# 1. PostgreSQL 版本检查
echo -e "\n[1/10] PostgreSQL 版本检查"
psql -U postgres -c "SELECT version();" | head -5

# 2. 连接数检查
echo -e "\n[2/10] 连接数检查"
psql -U postgres -c "
SELECT 
    count(*) AS current_conn,
    (SELECT setting FROM pg_settings WHERE name = 'max_connections')::int AS max_conn,
    ROUND(count(*) * 100.0 / (SELECT setting FROM pg_settings WHERE name = 'max_connections')::int, 1) AS usage_pct
FROM pg_stat_activity;
"

# 3. 数据库大小检查
echo -e "\n[3/10] 数据库大小检查"
psql -U postgres -c "
SELECT 
    datname,
    pg_size_pretty(pg_database_size(datname)) AS size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
"

# 4. 表大小和膨胀检查
echo -e "\n[4/10] 表膨胀检查（dead_tuple > 10000 的表）"
psql -U postgres -c "
SELECT 
    schemaname,
    tablename,
    n_live_tup,
    n_dead_tup,
    CASE WHEN n_live_tup > 0 
         THEN ROUND(n_dead_tup * 100.0 / n_live_tup, 2) 
         ELSE 0 END AS dead_pct
FROM pg_stat_user_tables
WHERE n_dead_tup > 10000
ORDER BY n_dead_tup DESC
LIMIT 10;
"

# 5. 索引使用率检查
echo -e "\n[5/10] 未使用的索引检查"
psql -U postgres -c "
SELECT 
    schemaname,
    tablename,
    indexname,
    idx_scan,
    pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
WHERE idx_scan = 0 
  AND indexrelid NOT IN (SELECT conindid FROM pg_constraint)
ORDER BY pg_relation_size(indexrelid) DESC
LIMIT 10;
"

# 6. 慢查询检查
echo -e "\n[6/10] 最近 5 分钟的慢查询（> 1 秒）"
psql -U postgres -c "
SELECT 
    now() - query_start AS duration,
    datname,
    usename,
    LEFT(query, 100) AS query_preview
FROM pg_stat_activity
WHERE state = 'active' 
  AND now() - query_start > interval '5 minutes'
ORDER BY duration DESC
LIMIT 5;
"

# 7. 复制状态检查
echo -e "\n[7/10] 流复制状态检查"
psql -U postgres -c "
SELECT 
    client_addr,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn,
    ROUND(EXTRACT(EPOCH FROM (now() - reply_time)), 2) AS replication_lag_sec
FROM pg_stat_replication;
"

# 8. WAL 归档状态检查
echo -e "\n[8/10] WAL 归档状态检查"
psql -U postgres -c "
SELECT 
    archived_count,
    last_archived_wal,
    last_archived_time,
    failed_count,
    last_failed_wal,
    last_failed_time
FROM pg_stat_archiver;
"

# 9. 缓存命中率检查
echo -e "\n[9/10] 缓存命中率检查"
psql -U postgres -c "
SELECT 
    round(sum(blks_hit) * 100.0 / sum(blks_read + blks_hit), 2) AS cache_hit_ratio,
    sum(blks_hit) AS hits,
    sum(blks_read) AS reads
FROM pg_stat_database
WHERE datname = current_database();
"

# 10. 磁盘空间检查
echo -e "\n[10/10] 磁盘空间检查"
df -h | grep -E '/dev|sd|nvme' | awk '{print $1, $2, $3, $4, $5, $6}'

echo -e "\n=========================================="
echo "健康检查完成"
echo "=========================================="