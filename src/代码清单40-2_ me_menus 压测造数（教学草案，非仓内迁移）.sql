-- 教学草案：非仓内迁移。步骤一：父行预置（tenant/user/client 已有的跳过）
INSERT INTO tenant (tenant_key, name)
VALUES ('load_tenant', '压测专用租户')
ON CONFLICT DO NOTHING;

-- 步骤二：批量压测用户。password 用 60 字符定长假哈希占位：
-- 过第 38 章的 $2 前缀巡检判据，且无法登录，压测结束随租户清理
INSERT INTO sys_user (username, password)
SELECT 'load_user_' || lpad(g::text, 4, '0'), '$2a$10$' || repeat('x', 53)
FROM generate_series(1, 5000) g
ON CONFLICT DO NOTHING;

-- 步骤三：member 行连带（uk_tenant_user 唯一约束，冲突跳过）
INSERT INTO tenant_member (tenant_id, user_id, member_name, status)
SELECT t.id, u.id, u.username, 1
FROM tenant t, sys_user u
WHERE t.tenant_key = 'load_tenant' AND u.username LIKE 'load_user_%'
ON CONFLICT DO NOTHING;

-- 步骤四：先建角色，再铺菜单与授权链。两条授权 INSERT 都以 LOAD_ROLE 为挂点，
-- 角色若没建成，后续会静默插 0 行、授权链断链零报错，正是本章警告过的短路陷阱
INSERT INTO sys_role (tenant_id, client_id, role_code, role_name)
SELECT id, '<真实client_id>', 'LOAD_ROLE', '压测角色' FROM tenant WHERE tenant_key = 'load_tenant'
ON CONFLICT DO NOTHING;
SELECT count(*) AS load_role_cnt FROM sys_role WHERE role_code = 'LOAD_ROLE';
-- 教学补强：自建唯一索引让造数可重入（详见 40.3 开头的口径说明）
CREATE UNIQUE INDEX IF NOT EXISTS uk_sys_menu_client_title ON sys_menu (client_id, title);
INSERT INTO sys_menu (client_id, parent_id, title, type)
SELECT '<真实client_id>', '00000000-0000-0000-0000-000000000000'::uuid, 'load_menu_' || g, 1
FROM generate_series(1, 500) g
ON CONFLICT DO NOTHING;
INSERT INTO tenant_member_role (member_id, role_id)
SELECT m.id, r.id FROM tenant_member m, sys_role r
WHERE m.tenant_id = (SELECT id FROM tenant WHERE tenant_key = 'load_tenant')
  AND r.role_code = 'LOAD_ROLE'
ON CONFLICT DO NOTHING;
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.id, mn.id FROM sys_role r, sys_menu mn
WHERE r.role_code = 'LOAD_ROLE' AND mn.client_id = '<真实client_id>'
ON CONFLICT DO NOTHING;