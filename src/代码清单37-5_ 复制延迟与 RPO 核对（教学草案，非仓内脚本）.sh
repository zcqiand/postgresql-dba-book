$ psql -d identity_saas
-- 必须在主库执行：pg_stat_replication 只在主库有行（第 36 章同一口径）
SELECT application_name, sync_state,
       write_lag, flush_lag, replay_lag,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes
FROM pg_stat_replication
ORDER BY sync_state DESC;
-- 期望：dc1_sync 的 sync_state = sync，同步提交下 replay_lag_bytes 稳态接近 0；
-- dc2_async 的 sync_state = async，字节差随写入速率波动（示意，随负载定）