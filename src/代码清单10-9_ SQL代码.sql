-- 查看 effective_cache_size
SHOW effective_cache_size;

-- 分析查询计划，验证是否使用了索引
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 100;