-- 第一步：问题定义
-- 收集到的信息：
-- - 告警时间：凌晨3:00
-- - 现象：连接失败 + 查询超时 + 复制延迟
-- - 影响：部分样品登记无法提交

-- 第二步：信息收集
-- 查看当前状态
SELECT
    count(*) AS total_conn,
    count(*) FILTER (WHERE state = 'active') AS active,
    count(*) FILTER (WHERE state = 'idle') AS idle,
    count(*) FILTER (WHERE state = 'idle in transaction') AS idle_in_tx
FROM pg_stat_activity;

-- 查看复制延迟
SELECT
    application_name,
    state,
    pg_wal_lsn_diff(sent_lsn, replay_lsn) AS lag_bytes
FROM pg_stat_replication;

-- 查看长查询
SELECT
    pid,
    query,
    now() - query_start AS duration
FROM pg_stat_activity
WHERE state != 'idle'
AND query_start < now() - interval '5 minutes';