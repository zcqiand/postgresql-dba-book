-- 查询2024年3月客户12345的订单
EXPLAIN ANALYZE
SELECT order_id, created_at, total_amount, status
FROM orders
WHERE customer_id = 12345
  AND created_at >= '2024-03-01'
  AND created_at < '2024-04-01'
ORDER BY created_at DESC;

-- 统计各分区数据量
SELECT
    p.relname AS partition_name,
    pg_size_pretty(pg_relation_size(p.oid)) AS size,
    (SELECT COUNT(*) FROM orders_2024_03) AS row_count
FROM pg_class p
JOIN pg_partition_root(pr.relid) = p.oid  -- 需要调整
WHERE p.relname LIKE 'orders_%'
ORDER BY p.relname;