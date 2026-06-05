ANALYZE orders;

EXPLAIN ANALYZE
SELECT * FROM orders WHERE customer_id = 12345;
-- 修复后：rows=20（准确），切换为 Index Scan
-- Execution Time: 0.05 ms