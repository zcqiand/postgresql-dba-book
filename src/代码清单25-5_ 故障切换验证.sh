# 注意：Patroni切换期间会有短暂不可写（通常几秒到十几秒），应用需要实现重连逻辑

# 查看当前集群状态
patronictl list
# Cluster: techtrade-db (8123456789012345678)
# Member          Member tag  Host         Port  Reconnect repls  Role      State       UI
# pg-node1                   192.168.1.11 5432  0        0/4A000000  2        async   leader   running  5432
# pg-node2        leader     192.168.1.12 5432  0        0/4A000000  1        async   备库     running  5432
# pg-node3                   192.168.1.13 5432  0        0/4A000000  0        async   sync     running  5432

# ========== 计划切换（Switchover）- 手动将 leader 切换到指定节点 ==========
# Switchover 用于计划内维护（如系统升级、硬件更换）
# 命令格式：patronictl switchover <cluster_name> --candidate <target_node>

# 将 leader 从 pg-node1 切换到 pg-node2（计划切换，需要指定候选节点）
patronictl switchover techtrade-db --candidate pg-node2
# 系统提示确认：
# Member pg-node1 [pg-node3] (192.168.1.11:5432): switchover candidate
# Current leader: pg-node1 (192.168.1.11:5432)
# Are you sure you want to switchover cluster techtrade-db, demoting current leader pg-node1? [y/N]: y
# 2026-06-04 00:00:00.12345 Successfully switched over to: "pg-node2"
<!-- src:kp-025-04 -->

# 验证切换结果
patronictl list
# 切换后 pg-node2 应变为 leader，pg-node1 变为 replica

# ========== 故障转移（Failover）- 节点故障后自动或手动触发 ==========
# 自动 failover：当 leader 节点宕机且 watchdog 启用时，Patroni 自动选举新 leader
# 手动 failover：用于测试场景（模拟节点故障）

# 模拟故障：停止当前 leader 的 Patroni 服务（生产环境勿操作！）
sudo systemctl stop patroni

# 观察集群自动 failover（约 30-60 秒，取决于 ttl 和心跳检测）
patronictl list
# 期望：原来的 replica 之一自动升级为新的 leader
<!-- src:kp-025-04 -->

# 手动指定新主节点（当自动 failover 未触发时使用）
# 注意：此操作用于灾难恢复场景
patronictl failover techtrade-db --member pg-node3
# 成功后 pg-node3 将成为新的 leader

# ========== 恢复故障节点 ==========
# 重新启动故障节点的 Patroni 服务
sudo systemctl start patroni

# 等待节点重新加入集群（作为 replica）
sleep 20
patronictl list
# 故障节点应自动以 replica 角色重新加入集群
<!-- src:kp-025-04 -->