sudo -u postgres psql << 'EOSQL'
-- 审计 DDL + 写操作 + 角色变更 + 杂项操作
ALTER SYSTEM SET pgaudit.log = 'ddl, write, role, misc';
-- 审计日志级别
ALTER SYSTEM SET pgaudit.log_level = 'log';
-- 不审计系统目录查询（减少噪音）
ALTER SYSTEM SET pgaudit.log_catalog = 'off';
-- 为每个被引用的表单独记录审计行
ALTER SYSTEM SET pgaudit.log_relation = 'on';

-- 配置对象级审计角色
CREATE ROLE pgaudit_audit_role NOLOGIN;
ALTER SYSTEM SET pgaudit.role = 'pgaudit_audit_role';

-- 配置日志轮转
ALTER SYSTEM SET log_rotation_age = '1d';
ALTER SYSTEM SET log_rotation_size = '100MB';
ALTER SYSTEM SET log_filename = 'postgresql-%Y-%m-%d_%H%M%S.log';
ALTER SYSTEM SET log_min_duration_statement = 1000;

-- 重新加载配置
SELECT pg_reload_conf();
EOSQL