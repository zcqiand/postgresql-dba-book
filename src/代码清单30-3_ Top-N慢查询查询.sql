SELECT
    query AS "SQL 语句",
    calls AS "调用次数",
    total_exec_time::numeric(10,2) AS "总执行时间(ms)",
    mean_exec_time::numeric(10,2) AS "平均执行时间(ms)",
    rows::bigint AS "返回行数",
    100.0 * shared_blks_hit / NULLIF(shared_blks_hit + shared_blks_read, 0)::numeric(5,2) AS "缓存命中率(%)"
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;