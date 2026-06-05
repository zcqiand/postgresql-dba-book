-- 配置同步复制：synchronous_standby_names 指定备节点
ALTER SYSTEM SET synchronous_standby_names = 'standby1,standby2';
ALTER SYSTEM SET synchronous_commit = 'on';  -- on=同步, remote_apply=远程应用
SELECT pg_reload_conf();