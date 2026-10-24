-- 查看特定查询的执行计划（如果有历史数据）
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT * FROM samples WHERE client_id = 12345 AND status = 'pending';

-- 对比索引是否被使用
EXPLAIN SELECT * FROM samples WHERE client_id = 12345;
-- 如果显示 Seq Scan，说明索引可能丢失