-- 以超级用户身份执行

-- 备份专用角色（只需要 SELECT 权限 + USAGE）
CREATE ROLE dba_backup WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER;
GRANT CONNECT ON DATABASE techtrade TO dba_backup;
GRANT USAGE ON SCHEMA public TO dba_backup;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dba_backup;
-- 确保未来创建的表也有权限
ALTER DEFAULT PRIVILEGES IN SCHEMA public
    GRANT SELECT ON TABLES TO dba_backup;

-- 监控专用角色（需要读取 pg_stat_* 视图）
CREATE ROLE dba_monitor WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER;
GRANT CONNECT ON DATABASE techtrade TO dba_monitor;
-- pg_stat_activity 等系统视图默认对所有角色可见
-- 但某些监控字段（如 query_text）需要 pg_read_all_stats 预定义角色
GRANT pg_read_all_stats TO dba_monitor;

-- 维护专用角色（需要 VACUUM ANALYZE 权限）
CREATE ROLE dba_maint WITH LOGIN NOCREATEDB NOCREATEROLE NOSUPERUSER;
GRANT CONNECT ON DATABASE techtrade TO dba_maint;
GRANT USAGE ON SCHEMA public TO dba_maint;
-- VACUUM ANALYZE 需要表的 OWNER 或 MAINTAIN 权限（PG 18 新增）
GRANT MAINTAIN ON ALL TABLES IN SCHEMA public TO dba_maint;