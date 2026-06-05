-- 步骤1：查看当前长查询
SELECT
    pid,
    usename,
    application_name,
    state,
    query,
    now() - query_start AS duration,
    wait_event_type,
    wait_event
FROM pg_stat_activity
WHERE state != 'idle'
ORDER BY duration DESC
LIMIT 20;

-- 步骤2：使用 pg_stat_statements 查找慢查询
SELECT
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    rows,
    100.0 * shared_blks_hit / NULLIF(shared_blks_hit + shared_blks_read, 0) AS hit_percent
FROM pg_stat_statements
ORDER BY mean_exec_time DESC
LIMIT 10;

-- 步骤3：查看 VACUUM 是否在执行（可能导致IO抖动）
SELECT
    pid,
    datname,
    relname,
    mode,
    type,
    pg_blocking_pids(pid) AS blocked_by
FROM pg_locks
WHERE locktype = 'relation'
AND NOT granted;