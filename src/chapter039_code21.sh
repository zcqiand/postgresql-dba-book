# 使用 Patroni 执行计划切换
patronictl -d etcd://192.168.56.100:2379 switchover
# 目标：选择 pg-standby1 作为新主节点

# 异地灾备中心验证数据完整性
psql -h 192.168.56.102 -U postgres -c "SELECT count(*) FROM trade_journal;"