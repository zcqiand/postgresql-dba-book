-- 原因1：统计信息陈旧，导致执行计划错误
ANALYZE samples;

-- 原因2：索引丢失或损坏
SELECT schemaname, tablename, indexname, idx_scan
FROM pg_stat_user_indexes
WHERE idx_scan = 0
AND schemaname = 'public';

-- 原因3：先生成绑定变量计划 vs 通用计划
-- PostgreSQL 使用的是预处理语句，参数化查询可能导致计划不适合特定值