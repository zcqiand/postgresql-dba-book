-- EXPLAIN ANALYZE 会真正执行查询，显示实际执行时间
EXPLAIN ANALYZE
SELECT order_id, customer_id, total_amount
FROM orders
WHERE status = 'shipped'
  AND created_at >= '2025-06-01';

-- 典型输出：
--                                           QUERY PLAN
-- ------------------------------------------------------------------
--  Seq Scan on orders  (cost=0.00..15420.00 rows=1200 width=20)
--                    (actual time=0.012..85.234 rows=8756 loops=1)
--    Filter: ((status = 'shipped'::text) AND (created_at >= '2025-06-01'::date))
--    Rows Removed by Filter: 991244
--  Planning Time: 0.089 ms
--  Execution Time: 92.456 ms
-- (5 rows)
--
-- 关键对比：
-- 预估 rows=1200  vs  实际 rows=8756  → 估算偏差 7.3 倍！
-- 原因：统计信息过时，需要执行 ANALYZE orders;