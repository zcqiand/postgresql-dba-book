-- 在成员姓名列上创建 trigram 索引
CREATE INDEX idx_member_name_trgm
ON tenant_member USING gin (member_name gin_trgm_ops);

-- 测试模糊搜索效果
EXPLAIN ANALYZE
SELECT member_name
FROM tenant_member
WHERE member_name % '张'
ORDER BY similarity(member_name, '张') DESC
LIMIT 10;