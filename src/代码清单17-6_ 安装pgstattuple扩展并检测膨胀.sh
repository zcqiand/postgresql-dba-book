# 创建 pgstattuple 扩展（需要超级用户权限）
sudo -u postgres psql -d techtrade -c "CREATE EXTENSION IF NOT EXISTS pgstattuple;"

# 检测 orders 表的膨胀情况
sudo -u postgres psql -d techtrade << 'EOF'
SELECT
    schemaname || '.' || relname AS 表名,
    pg_size_pretty(table_len) AS 物理大小,
    round(100.0 * dead_tuple_len / NULLIF(table_len, 0), 2) AS 死元组占比,
    dead_tuple_count AS 死元组数量,
    round(100.0 * free_space / NULLIF(table_len, 0), 2) AS 可用空间占比,
    tuple_count AS 有效元组数
FROM pgstattuple('public.orders');
EOF