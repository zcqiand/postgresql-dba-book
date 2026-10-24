#!/bin/bash
# TechTrade日常运维脚本（晨检版）

# ---------- 1. 连接验证 ----------
echo "=== 1. 连接验证 ==="
psql -c "SELECT current_database() AS db, current_user AS user, now() AS check_time;"

# ---------- 2. 昨日本站成交订单统计 ----------
echo "=== 2. 昨日本站成交订单统计 ==="
psql -c "SELECT count(*) AS yesterday_orders, coalesce(sum(total_amount),0) AS yesterday_sales FROM orders WHERE created_at >= (current_date - interval '1 day') AND created_at < current_date AND status = 'completed';"

# ---------- 3. 今日待处理订单 ----------
echo "=== 3. 今日待处理订单 ==="
psql -c "SELECT status, count(*) AS order_count FROM orders WHERE created_at >= current_date AND status IN ('pending', 'processing') GROUP BY status;"

# ---------- 4. 库存预警 ----------
echo "=== 4. 库存预警 ==="
psql -c "SELECT name, stock, CASE WHEN stock = 0 THEN '【缺货】' WHEN stock < 10 THEN '【紧急补货】' WHEN stock < 50 THEN '【需要补货】' ELSE '【正常】' END AS alert FROM products WHERE stock < 50 ORDER BY stock ASC;"

# ---------- 5. 数据库大小概览 ----------
echo "=== 5. 数据库大小概览 ==="
psql -c "SELECT '数据库总大小' AS metric, pg_size_pretty(pg_database_size(current_database())) AS value;"

echo "晨检完成！"