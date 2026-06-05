-- 3个备节点，配置quorum=2（至少2个确认才算成功）
ALTER SYSTEM SET synchronous_standby_names = 'ANY 2 (standby1, standby2, standby3)';
SELECT pg_reload_conf();