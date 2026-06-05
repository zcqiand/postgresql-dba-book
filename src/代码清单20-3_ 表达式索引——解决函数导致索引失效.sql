-- 场景：按邮箱前缀搜索用户（不区分大小写）
-- 反例：LOWER() 函数让普通索引失效
SELECT user_id, email FROM users WHERE LOWER(email) = 'admin@techtrade.com';
-- 执行计划：Seq Scan（全表扫描），因为 LOWER(email) 无法匹配 email 列上的索引

-- 正例：在表达式上创建索引
CREATE INDEX idx_users_email_lower ON users (LOWER(email));

-- 现在查询可以走索引了
EXPLAIN ANALYZE
SELECT user_id, email FROM users WHERE LOWER(email) = 'admin@techtrade.com';
-- 预期输出：Index Scan using idx_users_email_lower on users