-- 场景：两个大表都有主键索引（已排序）
EXPLAIN ANALYZE
SELECT o.order_id, p.payment_id, p.amount
FROM orders o
JOIN payments p ON p.order_id = o.order_id
WHERE o.order_id BETWEEN 100000 AND 200000;
-- 预期输出：
-- Merge Join (mergeCond: o.order_id = p.order_id)
--   -> Index Scan using orders_pkey on orders
--   -> Index Scan using payments_order_idx on payments