-- 方法1：运行时修改（临时生效，重启失效）
ALTER SYSTEM SET recovery_min_apply_delay = '10min';
SELECT pg_reload_conf();

-- 方法2：永久配置（在 postgresql.conf 中）
-- recovery_min_apply_delay = '1h'