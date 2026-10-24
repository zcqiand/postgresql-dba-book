# 演练在维护窗口做：先停写入让复制追平，再切主（promote，把备库提升为新主库）。高峰直接切主是赌博
$ psql -d identity_saas
\o dr-drill-identity-saas.txt
SELECT clock_timestamp() AS drill_started_at;
SELECT application_name, sync_state, replay_lag FROM pg_stat_replication;
SELECT pg_current_wal_lsn() AS lsn_before_switchover;
SELECT 'RPO 实测 = 追平后 replay_lag_bytes；RTO 实测 = promote 到应用恢复认证的墙钟差' AS drill_note;
\o
# 追平判据：pg_wal_lsn_diff(lsn_before_switchover, 目标备库 replay_lsn) = 0
# 切换后重跑 37-7 三条对账，再补切回演练，双向都能走通才算数