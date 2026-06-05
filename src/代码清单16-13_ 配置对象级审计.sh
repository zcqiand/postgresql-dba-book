sudo -u postgres psql -d techtrade << 'EOSQL'
-- 审计 orders 表：所有读写操作
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO pgaudit_audit_role;

-- 审计 users 表：所有操作（含结构变更）
GRANT ALL ON users TO pgaudit_audit_role;

-- 审计 payments 表：读写操作
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO pgaudit_audit_role;

-- 验证审计角色权限
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee = 'pgaudit_audit_role'
ORDER BY table_name, privilege_type;
EOSQL