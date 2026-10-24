-- 如果优化器仍然选择 Hash Join + Sort（数据量特别大时）
-- 检查 work_mem 是否足够

-- 查看当前 work_mem（默认 4MB）
SHOW work_mem;

-- 临时增大 work_mem（仅当前会话）
SET LOCAL work_mem = '64MB';

-- 重新执行查询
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

-- 观察 Hash Join 是否减少了 batch 数
-- Hash Join (Batches: 0) = 全部在内存中，无溢出
-- Hash Join (Batches: 2) = 溢出到磁盘，性能下降