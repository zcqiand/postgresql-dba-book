-- 验证1：查看所有表
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'techtrade'
ORDER BY table_name;

-- 验证2：插入测试数据
INSERT INTO techtrade.users (username, email, password_hash)
VALUES ('test_user', 'test@example.com', '$2b$12$abcdefghijklmnopqrstuv');

-- 验证3：查看表空间使用情况
SELECT
    relname AS table_name,
    pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_catalog.pg_statio_user_tables
WHERE schemaname = 'techtrade'
ORDER BY pg_total_relation_size(relid) DESC;