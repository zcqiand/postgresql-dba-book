-- 查看最近的死锁日志（需要在 postgresql.conf 中配置 log_lock_waits = on）
-- 然后在日志中搜索 "DETAIL:  process" 找到死锁相关日志

-- 强制终止持有锁的进程（最后手段）
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE pid IN (
    SELECT unnest(pg_blocking_pids(pid))
    FROM pg_stat_activity
    WHERE wait_event_type = 'Lock'
    LIMIT 1
);