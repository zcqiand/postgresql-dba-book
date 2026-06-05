-- 查看各表大小
SELECT
    schemaname,
    relname,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||relname)) AS total_size
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(schemaname||'.'||relname) DESC
LIMIT 10;

-- 查看 WAL 目录大小
-- 在 PostgreSQL 18 中 WAL 保存在 pg_wal 目录
SELECT pg_walfile_name(pg_current_wal_lsn()) AS current_wal;