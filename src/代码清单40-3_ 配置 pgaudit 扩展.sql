-- 40.3-b: 配置 pgaudit 扩展
psql -U postgres -d tradb <<'EOF'
-- 加载 pgaudit 扩展
CREATE EXTENSION IF NOT EXISTS pgaudit;

-- 配置审计范围：读、写、会话、角色变更
ALTER SYSTEM SET pgaudit.log = 'write, read, session, role';
ALTER SYSTEM SET pgaudit.log_catalog = 'on';
ALTER SYSTEM SET pgaudit.log_parameter = 'on';
ALTER SYSTEM SET pgaudit.log_statement_once = 'off';

-- 审计日志写入专用表空间
ALTER SYSTEM SET pgaudit.log_directory = '/pgAudit/logs';

-- 重新加载配置
SELECT pg_reload_conf();
EOF