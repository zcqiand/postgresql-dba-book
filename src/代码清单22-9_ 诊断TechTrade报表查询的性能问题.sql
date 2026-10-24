-- 每日各品类销量统计报表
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

-- 关键输出：
-- Seq Scan on orders (rows=5000 ... actual=1250000)
-- Execution Time: 185420.35 ms（约 3 分钟）
-- rows 估算 5000 vs 实际 125 万——典型统计信息过期