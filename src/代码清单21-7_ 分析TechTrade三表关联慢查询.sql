-- 原始查询（慢查询）
EXPLAIN ANALYZE
SELECT c.customer_name, o.order_id, o.created_at,
       oi.product_name, oi.quantity, oi.unit_price
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE c.region = '华东'
  AND o.created_at > '2026-01-01'
ORDER BY o.created_at DESC
LIMIT 100;

-- 可能的执行计划（问题版本）：
-- Sort (cost=... rows=500000 width=...)
--   -> Hash Join
--        -> Seq Scan on order_items  -- 500万行全表扫描
--        -> Hash
--             -> Hash Join
--                  -> Seq Scan on customers  -- 全表扫描
--                  -> Hash
--                       -> Seq Scan on orders  -- 全表扫描