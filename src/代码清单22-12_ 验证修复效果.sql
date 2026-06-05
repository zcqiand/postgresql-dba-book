-- 再次执行报表查询
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT p.category,
       DATE(o.order_time) AS order_date,
       COUNT(*) AS order_count,
       SUM(o.total_amount) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_time BETWEEN '2025-11-01' AND '2025-11-30'
GROUP BY p.category, DATE(o.order_time)
ORDER BY order_date, total_revenue DESC;

-- 修复后输出：
-- Hash Join (rows=1250000 ... actual=1250000)
--   -> Index Scan using idx_orders_time on orders
--      (rows=1250000 actual=1250000)
--   -> Hash -> Seq Scan on products
-- Execution Time: 3420.15 ms（约 3.4 秒）
--
-- 关键改善：
-- 1. rows 估算从 5000 → 1250000（与实际匹配）
-- 2. 优化器选择了 Index Scan 而不是 Seq Scan
-- 3. 执行时间从 185 秒 → 3.4 秒（提升 54 倍）