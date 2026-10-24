-- 查看当前连接数和最大连接数
SELECT
    count(*) as current_connections,
    current_setting('max_connections')::int as max_connections,
    round(count(*) * 100.0 / current_setting('max_connections')::int, 2) as usage_pct
FROM pg_stat_activity;