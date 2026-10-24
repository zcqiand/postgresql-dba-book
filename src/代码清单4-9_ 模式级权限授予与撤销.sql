-- 授予用户访问特定模式的权限
GRANT USAGE ON SCHEMA orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA orders TO app_user;

-- 授予创建对象的权限
GRANT CREATE ON SCHEMA orders TO app_user;

-- 撤销权限
REVOKE CREATE ON SCHEMA orders FROM app_user;