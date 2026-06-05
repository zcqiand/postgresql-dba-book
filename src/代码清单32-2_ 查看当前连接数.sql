-- 步骤1：查看当前连接数
SELECT
    count(*) AS total_connections,
    count(*) FILTER (WHERE state = 'active') AS active_connections,
    count(*) FILTER (WHERE state = 'idle') AS idle_connections,
    count(*) FILTER (WHERE state = 'idle in transaction') AS idle_in_transaction
FROM pg_stat_activity;

-- 步骤2：查看最大连接数限制
SHOW max_connections;

-- 步骤3：查看各应用的连接分布
SELECT
    application_name,
    count(*) AS connection_count
FROM pg_stat_activity
GROUP BY application_name
ORDER BY connection_count DESC;

-- 步骤4：查看长时间运行的查询
SELECT
    pid,
    usename,
    query,
    now() - query_start AS running_time
FROM pg_stat_activity
WHERE state = 'active' AND query_start < now() - interval '10 minutes'
ORDER BY running_time DESC;