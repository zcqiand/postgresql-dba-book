-- 授予表权限
GRANT SELECT, INSERT ON my_table TO app_user;

-- 授予序列权限（用于SERIAL类型的自动递增）
GRANT USAGE, SELECT ON SEQUENCE my_table_id_seq TO app_user;

-- 授予schema权限
GRANT USAGE ON SCHEMA orders TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA orders TO app_user;

-- 授予数据库级别的权限
GRANT CONNECT ON DATABASE mydb TO app_user;

-- 回收权限
REVOKE INSERT ON my_table FROM app_user;