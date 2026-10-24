-- 订单表结构（简化）
-- orders(order_id, customer_id, status, created_at, total_amount)

-- 场景2：客服系统只查询"待处理"订单
SELECT order_id, customer_id, created_at, total_amount
FROM orders
WHERE status = 'pending'
  AND created_at > '2026-05-01'
ORDER BY created_at DESC
LIMIT 50;

-- 反例：全量索引（覆盖所有状态，索引体积大）
-- CREATE INDEX idx_orders_status_created ON orders(status, created_at);

-- 正例：部分索引（只索引待处理订单）
CREATE INDEX CONCURRENTLY idx_orders_active_pending
    ON orders(created_at DESC)
    WHERE status = 'pending';

-- 验证
EXPLAIN ANALYZE
SELECT order_id, customer_id, created_at, total_amount
FROM orders
WHERE status = 'pending'
  AND created_at > '2026-05-01'
ORDER BY created_at DESC
LIMIT 50;
-- 预期：Index Scan using idx_orders_active_pending