-- 对账一：tenant_member 与 sys_user 双写完整性——
-- 每条成员必须挂到一个真实用户，孤儿行说明双写断过
SELECT count(*) AS orphan_members
FROM tenant_member m
LEFT JOIN sys_user u ON u.id = m.user_id
WHERE u.id IS NULL;

-- 对账二：租户边界不变量（37-1 跨租户事故的 SQL 化巡检）——
-- 成员绑定的角色必须与成员同租户，返回任何一行都等于越权隐患现形
SELECT m.tenant_id AS member_tenant, r.tenant_id AS role_tenant, count(*) AS cnt
FROM tenant_member_role mr
JOIN tenant_member m ON m.id = mr.member_id
JOIN sys_role r ON r.id = mr.role_id
WHERE m.tenant_id <> r.tenant_id
GROUP BY 1, 2;

-- 对账三：应用订阅外键对账——tenant_application 必须挂到真实 oauth_client
SELECT count(*) AS orphan_applications
FROM tenant_application a
LEFT JOIN oauth_client c ON c.client_id = a.client_id
WHERE c.client_id IS NULL;