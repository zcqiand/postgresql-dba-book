SELECT
    query,
    calls,
    mean_exec_time::numeric(10,2) AS mean_ms,
    max_exec_time::numeric(10,2) AS max_ms,
    rows::bigint AS total_rows
FROM pg_stat_statements
WHERE calls > 5
ORDER BY mean_exec_time DESC
LIMIT 10;