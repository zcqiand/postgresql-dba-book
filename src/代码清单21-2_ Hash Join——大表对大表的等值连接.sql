-- 场景：orders(100万行) JOIN order_items(500万行)，无合适索引
EXPLAIN ANALYZE
SELECT o.order_id, oi.product_id, oi.quantity
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.created_at > '2026-05-01';
-- 预期输出：
-- Hash Join (hashCond: o.order_id = oi.order_id)
--   -> Seq Scan on orders (filter: created_at > '2026-05-01')
--   -> Hash
--        -> Seq Scan on order_items