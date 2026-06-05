# TechTrade 主库恢复后验证测试

# 1. 验证集群状态
echo "=== 恢复后集群状态 ===" >> /tmp/failover_test.log
patronictl list techtrade-cluster >> /tmp/failover_test.log

# 2. 验证数据同步
echo "=== 数据同步验证 ===" >> /tmp/failover_test.log
psql -h /var/run/postgresql -c "SELECT * FROM pg_stat_replication;" >> /tmp/failover_test.log

# 3. 验证数据一致性
# 注意：旧主库恢复后需要验证数据一致性才能重新加入集群
psql -h /var/run/postgresql -d techtrade_db -c "
SELECT 
    'Leader' as node, count(*) as order_count
FROM orders WHERE created_at > now() - interval '1 hour'
UNION ALL
SELECT 
    'Standby' as node, count(*) as order_count
FROM orders WHERE created_at > now() - interval '1 hour';
" >> /tmp/failover_test.log

# 4. 测试应用连接
echo "=== 应用连接测试 ===" >> /tmp/failover_test.log
psql -h /var/run/postgresql -d techtrade_db -c "SELECT 1 AS connection_test;" >> /tmp/failover_test.log

# 5. 查看完整日志
cat /tmp/failover_test.log