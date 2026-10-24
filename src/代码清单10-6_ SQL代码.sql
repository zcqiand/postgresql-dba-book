-- 验证 shared_buffers 当前值
SHOW shared_buffers;

-- 查看缓冲区命中率
SELECT
    pg_stat_get_db_blocks_hit(oid) AS hit,
    pg_stat_get_db_blocks_fetched(oid) AS fetch,
    round(100.0 * pg_stat_get_db_blocks_hit(oid) / NULLIF(pg_stat_get_db_blocks_fetched(oid), 0), 2) AS hit_ratio
FROM pg_database
WHERE datname = current_database();