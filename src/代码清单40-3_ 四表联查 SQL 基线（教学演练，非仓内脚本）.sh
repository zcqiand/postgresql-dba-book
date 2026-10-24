$ psql -d identity_saas
EXPLAIN (ANALYZE, BUFFERS)
SELECT count(*) AS menu_cnt
FROM tenant_member m
JOIN tenant_member_role mr ON mr.member_id = m.id
JOIN sys_role_menu rm ON rm.role_id = mr.role_id
JOIN sys_menu mn ON mn.id = rm.menu_id
WHERE m.user_id = (SELECT id FROM sys_user WHERE username = 'load_user_0001');