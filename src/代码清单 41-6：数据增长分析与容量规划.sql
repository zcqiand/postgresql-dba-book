
-- 1. 统计各表的数据量增长趋势
SELECT 
    schemaname,
    tablename,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS total_size,
    pg_size_pretty(pg_relation_size(schemaname||'.'||tablename)) AS table_size,
    n_live_tup AS row_count,
    n_dead_tup AS dead_rows
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC
LIMIT 20;

-- 2. 计算日均增长量（示例查询）
WITH daily_growth AS (
    SELECT 
        date_trunc('day', created_at) AS day,
        COUNT(*) AS order_count
    FROM orders
    WHERE created_at >= CURRENT_DATE - INTERVAL '30 days'
    GROUP BY date_trunc('day', created_at)
)
SELECT 
    AVG(order_count) AS avg_daily_orders,
    MAX(order_count) AS peak_daily_orders,
    AVG(order_count) * 30 AS estimated_monthly_growth
FROM daily_growth;

-- 3. 预测未来 3 年的数据量
-- 假设：当前 100 万订单，日均增长 1000，保留 3 年
-- 3年总量 = 100万 + 1000 * 365 * 3 ≈ 210 万
-- 每行平均 200 字节 → 约 420 MB 数据
-- 索引约占数据大小的 50% → 约 210 MB
-- 预留 3 倍余量 → 需要约 2 GB 存储空间