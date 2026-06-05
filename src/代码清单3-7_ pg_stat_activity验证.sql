-- 在 psql 会话中执行以下查询，对比 ps 输出中的 PID
SELECT
    pid,
    usename,
    application_name,
    client_addr,
    state,
    backend_type
FROM pg_stat_activity
WHERE datname = 'postgres';