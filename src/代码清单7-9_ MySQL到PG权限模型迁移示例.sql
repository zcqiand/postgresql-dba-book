-- 第一步：创建角色（对应MySQL的账户角色）
CREATE ROLE app_connection;
CREATE ROLE report_connection;
CREATE ROLE admin_connection;

-- 第二步：授予对象权限（对应MySQL的GRANT）
GRANT CONNECT ON DATABASE techtrade TO app_connection;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_connection;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_connection;

GRANT CONNECT ON DATABASE techtrade TO report_connection;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_connection;

-- 第三步：创建实际登录用户（对应MySQL的user@host）
CREATE ROLE app_user WITH LOGIN PASSWORD 'app_secure_password';
GRANT app_connection TO app_user;

CREATE ROLE report_user WITH LOGIN PASSWORD 'report_secure_password';
GRANT report_connection TO report_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'admin_secure_password' NOSUPERUSER;
GRANT admin_connection TO admin_user;
GRANT ALL ON DATABASE techtrade TO admin_user;