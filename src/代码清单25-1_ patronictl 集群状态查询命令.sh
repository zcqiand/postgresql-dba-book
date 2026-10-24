# 查看当前集群状态（节点名称、角色、状态）
patronictl list
# 输出示例：
# Cluster: techtrade-db (8123456789012345678)
# Member          Member tag  Host         Port  Reconnect repls  Role      State       UI
# pg-node1        leader      192.168.1.11 5432  0        0/3D000000  2        async  备库     running  5432
# pg-node2                     192.168.1.12 5432  0        0/3D000000  1        async   leader   running  5432
# pg-node3                     192.168.1.13 5432  0        0/3D000000  0        async   sync     running  5432

# 查看 Patroni 当前配置（只读）
patronictl show-config
# 输出示例：
# loop_wait: 10
# ttl: 30
# retry_timeout: 10
# maximum_lag_on_failover: 1048576
# ...（完整的 DCS 配置）

# 查看指定成员详细信息
patronictl list techtrade-db pg-node1
# Member: pg-node1
# Host: 192.168.1.11
# Port: 5432
# Role: leader
# State: running
# Timeline: 3
# LSN: 0/3D000000
<!-- src:kp-025-01 -->

# 实时监控集群健康状态（轮询）
watch -n 2 'patronictl list'
<!-- src:kp-025-01 -->