-- 反例：全量索引（浪费空间，因为80%的数据是已完成的订单，永远不会出现在查询中）
CREATE INDEX idx_orders_status ON orders(status);
-- 索引大小：约 214MB

-- 正例：部分索引（只索引需要查询的数据）
CREATE INDEX idx_orders_pending ON orders(created_at)
    WHERE status = 'pending';
-- 索引大小：约 1MB（只覆盖50万行）

-- 查询验证：部分索引会被优化器自动使用
EXPLAIN ANALYZE
SELECT order_id, customer_id, created_at
FROM orders
WHERE status = 'pending'
  AND created_at > '2026-06-01'
ORDER BY created_at DESC;
-- 预期输出：Index Scan using idx_orders_pending on orders