-- 假设1：idle in transaction 连接过多
-- 验证：查看 idle in transaction 时长
SELECT
    pid,
    usename,
    query_start,
    now() - query_start AS idle_duration,
    state
FROM pg_stat_activity
WHERE state = 'idle in transaction'
ORDER BY idle_duration DESC;

-- 假设2：某个查询持有锁导致其他查询等待
-- 验证：查看锁等待
SELECT
    l.locktype,
    l.relation::regclass,
    l.mode,
    p.pid,
    p.query,
    pg_blocking_pids(p.pid) AS blocked_by
FROM pg_locks l
JOIN pg_stat_activity p ON l.pid = p.pid
WHERE NOT l.granted;