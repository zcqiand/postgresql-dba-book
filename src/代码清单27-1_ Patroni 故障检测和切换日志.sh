# 查看 Patroni 日志，了解故障检测和切换全过程
# PostgreSQL 18.4 + Patroni 4.x 环境

# 1. 查看 Patroni 服务状态
systemctl status patroni-postgresql.service

# 2. 监控 Patroni 日志，观察故障检测过程
journalctl -u patroni-postgresql.service -f &
# 预期输出片段：
# 2026-06-04 14:32:15,123 INFO: Lock owner: pg-primary; I am pg-primary
# 2026-06-04 14:32:45,456 WARNING: TCP connection to pg-primary is broken
# 2026-06-04 14:32:46,789 INFO: Demoting self to standby
# 2026-06-04 14:32:47,012 INFO: promoted to leader

# 3. 在备节点观察切换事件
journalctl -u patroni-postgresql.service -f &
# 预期输出片段：
# 2026-06-04 14:32:48,234 INFO: Lock owner: pg-primary; I am pg-standby
# 2026-06-04 14:32:49,567 INFO: Promoted leader is pg-standby
# 2026-06-04 14:32:50,890 INFO: released leader key after promote

# 4. 验证集群当前状态
patronictl list techtrade-cluster
# 预期输出：
# Cluster: techtrade-cluster (8976543210)
#         Member         | Role    | State   | TL    | Lag in MB | Tags
#         ----------------+---------+---------+-------+------------+-----
#         pg-standby     | Leader  | running | 12345 |            | {}
#         pg-primary     | Standby | stopped |       | 0.0       | {}