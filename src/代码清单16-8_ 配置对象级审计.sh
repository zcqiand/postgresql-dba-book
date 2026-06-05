sudo -u postgres psql << 'EOF'
-- 创建审计角色（不需要登录权限）
CREATE ROLE pgaudit_audit_role NOLOGIN;

-- 配置 pgAudit 使用该角色
ALTER SYSTEM SET pgaudit.role = 'pgaudit_audit_role';
SELECT pg_reload_conf();

-- 只审计 orders 表的读写操作
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO pgaudit_audit_role;

-- 审计 users 表的所有操作（包括结构变更）
GRANT ALL ON users TO pgaudit_audit_role;
EOF