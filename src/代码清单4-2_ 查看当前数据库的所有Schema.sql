-- 查看当前数据库的所有 Schema
SELECT schema_name FROM information_schema.schemata;

-- 查看 search_path 当前配置
SHOW search_path;

-- 典型返回值："$user", public
-- $user 意味着先搜索与用户名同名的 Schema