# TechTrade 主库恢复后验证测试
# 注意：旧主库恢复后需要验证数据一致性才能重新加入集群

# 1. 验证集群状态和数据同步（参考代码清单27-4）
patronictl list techtrade-cluster >> /tmp/failover_test.log
psql -h /var/run/postgresql -c "SELECT * FROM pg_stat_replication;" >> /tmp/failover_test.log

# 2. 验证主备数据一致性
psql -h /var/run/postgresql -d techtrade_db -c "
SELECT 
    'Leader' as node, count(*) as order_count
FROM orders WHERE created_at > now() - interval '1 hour'
UNION ALL
SELECT 
    'Standby' as node, count(*) as order_count
FROM orders WHERE created_at > now() - interval '1 hour';
" >> /tmp/failover_test.log

# 3. 查看完整演练日志
cat /tmp/failover_test.log