-- 止血：终止 idle in transaction 连接
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE state = 'idle in transaction'
AND query_start < now() - interval '10 minutes';

-- 验证：确认连接数下降
SELECT count(*) FROM pg_stat_activity;

-- 检查复制是否恢复
SELECT
    application_name,
    state,
    pg_wal_lsn_diff(sent_lsn, replay_lsn) AS lag_bytes
FROM pg_stat_replication;