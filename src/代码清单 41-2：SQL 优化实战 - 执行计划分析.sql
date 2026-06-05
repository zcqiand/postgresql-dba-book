
-- 开启执行计划分析
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT o.order_id, o.order_no, u.username, p.title, o.quantity, o.total_amount
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN products p ON o.product_id = p.product_id
WHERE o.created_at >= CURRENT_DATE - INTERVAL '7 days'
ORDER BY o.created_at DESC
LIMIT 100;

-- 执行计划解读关键点：
-- 1. Seq Scan vs Index Scan：大量数据扫描应使用索引
-- 2. Nested Loop vs Hash Join：根据数据量选择合适的 join 方式
-- 3. Buffers：shared hit 表示从缓存读取，read 表示从磁盘读取
-- 4. Actual Rows vs Estimated Rows：差距大说明统计信息过期