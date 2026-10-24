#!/bin/bash
# TechTrade 读写分离验证脚本

echo "=== 1. 连接性验证 ==="
# 写连接测试
psql -h localhost -p 5433 -U app_user -d techtrade -c "SELECT '主库写连接成功' AS result;"

echo "=== 2. 读写分离功能验证 ==="
# 写入测试
psql -h localhost -p 5433 -U app_user -d techtrade -c "
INSERT INTO orders (user_id, product_id, quantity, total_price) 
VALUES (1, 1, 2, 178.00);
" && echo "写操作成功"

# 读取测试
psql -h localhost -p 5434 -U app_user -d techtrade -c "SELECT * FROM orders LIMIT 3;"

echo "=== 3. 负载均衡统计 ==="
curl -s http://localhost:8404/stats | grep -E "(techtrade_write|techtrade_read)"

echo "=== 验证完成 ==="