-- 第一步：给关键字段加索引
CREATE INDEX CONCURRENTLY idx_customers_region
    ON customers(region);                     -- customers 表按地区过滤

CREATE INDEX CONCURRENTLY idx_orders_customer_created
    ON orders(customer_id, created_at DESC);  -- orders 表按客户+时间

CREATE INDEX CONCURRENTLY idx_order_items_order
    ON order_items(order_id);                 -- order_items 按订单关联

-- 第二步：改写 SQL（限制驱动表结果集）
EXPLAIN ANALYZE
SELECT c.customer_name, o.order_id, o.created_at,
       oi.product_name, oi.quantity, oi.unit_price
FROM (
    SELECT customer_id
    FROM customers
    WHERE region = '华东'
) c_subset
JOIN customers c ON c.customer_id = c_subset.customer_id
JOIN orders o ON o.customer_id = c.customer_id
    AND o.created_at > '2026-01-01'
JOIN order_items oi ON oi.order_id = o.order_id
ORDER BY o.created_at DESC
LIMIT 100;

-- 优化后预期执行计划：
-- Limit
--   -> Nested Loop
--        -> Index Scan using idx_orders_customer_created  -- 索引扫描
--        -> Index Scan using idx_order_items_order         -- 索引查找