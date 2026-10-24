-- 场景：复杂统计查询，中间结果需要多次引用

-- 反例：MATERIALIZED CTE 在 PG 12+ 中强制物化（写入临时表）
WITH monthly_stats AS MATERIALIZED (
    SELECT customer_id,
           DATE_TRUNC('month', created_at) AS month,
           COUNT(*) AS order_count,
           SUM(total_amount) AS total_spent
    FROM orders
    WHERE created_at > '2026-01-01'
    GROUP BY customer_id, DATE_TRUNC('month', created_at)
)
SELECT ms1.customer_id, ms1.month, ms1.order_count,
       ms2.month AS prev_month, ms2.order_count AS prev_count
FROM monthly_stats ms1
LEFT JOIN monthly_stats ms2
  ON ms1.customer_id = ms2.customer_id
  AND ms2.month = ms1.month - INTERVAL '1 month';
-- 物化 CTE 结果只计算一次，后续引用直接读临时表
-- 适合：中间结果被多次引用且计算代价高

-- 正例（inline CTE）：默认行为（PG 12+），优化器内联展开
WITH active_customers AS (
    SELECT customer_id FROM customers WHERE status = 'active'
)
SELECT o.order_id, o.total_amount
FROM orders o
WHERE o.customer_id IN (SELECT customer_id FROM active_customers);
-- inline CTE 等价于直接写在 WHERE 中
-- 优化器可以自由选择执行计划