-- 情况1：角色是INHERIT（默认）
-- SET ROLE TO u; 后自动继承所有所属角色的权限

-- 情况2：角色是NOINHERIT
-- SET ROLE TO u; 后需要显式SET ROLE才能获得权限