$ psql -d identity_saas
-- 主库执行：replay_lag 就是双花窗口的长度（第 36 章同一口径）
SELECT application_name, sync_state,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes,
       replay_lag
FROM pg_stat_replication
ORDER BY sync_state DESC;
-- 读法：dc2 的 replay_lag 越大，旧 token 在从库侧保持「未撤销」错觉的时间越长；
-- 这一行数字就是 39.4 决策树上「秒级窗口可容忍」的实测依据