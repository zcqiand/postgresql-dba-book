-- 场景：小表 customers(1000行) JOIN 大表 orders(100万行)
-- orders.customer_id 上有索引

EXPLAIN ANALYZE
SELECT c.customer_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE c.region = '华东';
-- 预期输出：
-- Nested Loop
--   -> Seq Scan on customers (filter: region='华东')
--   -> Index Scan using idx_orders_customer on orders