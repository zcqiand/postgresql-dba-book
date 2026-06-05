# 模拟 TechTrade 主库故障场景
# 注意：在测试环境执行，生产环境需谨慎

# 1. 确认当前主节点
patronictl list techtrade-cluster
# 假设 pg-primary 为当前主节点，pg-standby 为备节点

# 2. 记录故障前状态
echo "=== 故障前状态 ===" >> /tmp/failover_test.log
date >> /tmp/failover_test.log
patronictl list techtrade-cluster >> /tmp/failover_test.log

# 3. 模拟主节点网络中断
iptables -A INPUT -p tcp -s pg-standby --dport 5432 -j ACCEPT
iptables -A INPUT -p tcp --dport 5432 -j DROP
echo "主节点网络已隔离" >> /tmp/failover_test.log

# 4. 观察 Patroni 检测和切换（约 30 秒）
sleep 35
echo "=== Patroni 检测和切换 ===" >> /tmp/failover_test.log
journalctl -u patroni-postgresql.service --since="1 minute ago" >> /tmp/failover_test.log

# 5. 验证新主节点已当选
patronictl list techtrade-cluster >> /tmp/failover_test.log