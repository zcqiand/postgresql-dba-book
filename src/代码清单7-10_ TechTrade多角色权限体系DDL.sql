-- ===================== 角色创建 =====================
-- 管理员角色
CREATE ROLE techtrade_admin;
ALTER ROLE techtrade_admin WITH SUPERUSER;

-- 运营角色
CREATE ROLE techtrade_operator INHERIT;

-- 客服角色
CREATE ROLE techtrade_support INHERIT;

-- 财务角色
CREATE ROLE techtrade_finance INHERIT;