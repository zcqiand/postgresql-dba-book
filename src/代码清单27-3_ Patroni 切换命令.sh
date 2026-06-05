# Patroni 切换操作：switchover（计划切换）和 failover（故障转移）
# 警告：自动故障转移存在风险，可能导致数据丢失或脑裂，必须经过充分测试

# 1. 计划切换（switchover）：将主节点平滑切换到备节点
patronictl switchover techtrade-cluster \
  --candidate=pg-standby \
  --force
# Are you sure you want to switchover cluster techtrade-cluster to pg-standby? [y/N]: y
# Successfully switched over to 'pg-standby'

# 2. 故障转移（failover）：当主节点不可用时手动触发备节点提升
patronictl failover techtrade-cluster \
  --candidate=pg-standby

# 3. 查看切换后的集群状态
patronictl list techtrade-cluster