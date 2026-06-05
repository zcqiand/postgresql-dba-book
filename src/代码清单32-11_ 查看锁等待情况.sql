-- 步骤1：查看当前锁等待情况
SELECT
    pid,
    usename,
    application_name,
    query,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity
WHERE wait_event_type = 'Lock';

-- 步骤2：查看详细的锁信息
SELECT
    l.locktype,
    l.relation::regclass,
    l.mode,
    l.granted,
    l.fastpath,
    p.pid,
    p.usename,
    p.query,
    p.state,
    pg_blocking_pids(p.pid) AS blocked_by_pids
FROM pg_locks l
JOIN pg_stat_activity p ON l.pid = p.pid
WHERE l.locktype != 'virtualxid'
ORDER BY l.granted, p.state;