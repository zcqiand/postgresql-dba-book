# 检查主数据中心网络连通性
ping 192.168.56.101
telnet 192.168.56.101 5432

# 检查Patroni DCS状态（如果使用etcd/Consul）
patronictl -d etcd://192.168.56.100:2379 list