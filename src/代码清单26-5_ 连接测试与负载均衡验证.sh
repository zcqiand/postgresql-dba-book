# 测试 HAProxy 主库连接（写操作）
psql -h localhost -p 5433 -U app_user -d techtrade -c "SELECT 1 AS connection_type, inet_server_addr() AS server_ip;"

# 测试 HAProxy 备库池连接（读操作）
psql -h localhost -p 5434 -U app_user -d techtrade -c "SELECT 1 AS connection_type, inet_server_addr() AS server_ip;"

# 多次连接测试负载均衡（观察 server_ip 变化）
echo "=== 负载均衡测试 ==="
for i in {1..10}; do
    psql -h localhost -p 5434 -U app_user -d techtrade -t -c "SELECT inet_server_addr() AS replica_ip;"
done

# HAProxy 管理界面健康检查
curl -s http://localhost:8404/stats | grep -E "(postgres_master|postgres_replicas)"

# PgBouncer 管理命令
psql -h 127.0.0.1 -p 6432 -U pgbouncer_admin -c "SHOW POOLS;"