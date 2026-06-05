-- BUFFERS 选项显示磁盘 I/O 和缓存命中情况
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, total_amount
FROM orders
WHERE status = 'shipped'
  AND created_at >= '2025-06-01';

-- 典型输出：
--  Seq Scan on orders  (cost=0.00..15420.00 rows=1200 width=20)
--                    (actual time=0.015..78.901 rows=8756 loops=1)
--    Filter: ...
--    Rows Removed by Filter: 991244
--    Buffers: shared hit=234 read=5678
--  Planning Time: 0.092 ms
--  Execution Time: 86.321 ms
--
-- Buffers 解读：
-- shared hit=234：从 PostgreSQL 共享缓冲区命中234个页（内存读取）
-- shared read=5678：从磁盘读取5678个页（磁盘 I/O）
-- 命中率 = 234 / (234+5678) ≈ 4% → 大量数据未缓存，冷查询