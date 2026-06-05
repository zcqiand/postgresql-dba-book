# ========== TechTrade HA 集群验证 ==========

# 1. 验证 etcd 集群健康状态
etcdctl --endpoints=http://192.168.1.101:2379,http://192.168.1.102:2379,http://192.168.1.103:2379 endpoint health
# 期望输出：
# http://192.168.1.101:2379 is healthy: successfully committed endpoint: took = 1.234ms
# http://192.168.1.102:2379 is healthy: successfully committed endpoint: took = 1.456ms
# http://192.168.1.103:2379 is healthy: successfully committed endpoint: took = 1.678ms

# 2. 验证 Patroni 集群状态
patronictl list
# 期望输出（3个节点都在线，pg-node1 为 leader）：
# Cluster: techtrade-db (8123456789012345678)
# Member          Member tag  Host         Port  Reconnect repls  Role      State       UI
# pg-node1        leader     192.168.1.11 5432  0        0/5A000000  2        async   leader   running  5432
# pg-node2                   192.168.1.12 5432  0        0/5A000000  1        async   replica  running  5432
# pg-node3                   192.168.1.13 5432  0        0/5A000000  0        async   sync     running  5432
<!-- src:kp-025-01 -->

# 3. 验证数据库连接
psql -h 192.168.1.11 -U postgres -c "SELECT version();"
# 期望输出 PostgreSQL 18.4 版本信息

# 4. 验证流复制状态
psql -h 192.168.1.12 -U postgres -c "SELECT * FROM pg_stat_replication;"
# 期望输出显示复制连接和 LSN 延迟

# 5. 测试应用连接串（使用 VIP 测试）
# 注意：需要配置 keepalived 或 PA 逻辑实现 VIP 漂移
# 临时测试：直连主库
psql -h 192.168.1.11 -U app_user -d techtrade -c "SELECT current_database(), current_user;"
# 期望输出 techtrade 和 app_user

# 6. 执行计划切换测试
patronictl switchover techtrade-db --candidate pg-node3
# 输入 y 确认
# 验证切换后 pg-node3 成为新的 leader
patronictl list
<!-- src:kp-025-04 -->

# 7. 模拟故障测试
# 在 pg-node3 上停止 Patroni 服务
sudo systemctl stop patroni
# 观察集群自动选举（约 30 秒）
patronictl list
# 期望：pg-node3 状态变为 stopped，其他节点之一自动升级为 leader

# 恢复 pg-node3
sudo systemctl start patroni
sleep 20
patronictl list
# 期望：pg-node3 以 replica 身份重新加入集群
<!-- src:kp-025-04 -->

# 8. 验证配置修改（通过 patronictl edit-config）
# 注意：不要直接修改 YAML 文件
patronictl show-config
# 查看当前配置

# 修改 loop_wait 参数（示例）
patronictl edit-config -k loop_wait -v 15
# 验证修改生效
patronictl show-config
# loop_wait 应变为 15
<!-- src:kp-025-03 -->

# 9. 性能基准测试（使用 pgbench）
pgbench -h 192.168.1.11 -U postgres -i techtrade
pgbench -h 192.168.1.11 -U postgres -c 10 -j 4 -T 60 techtrade
# 观察 TPS 和延迟指标

# 10. 清理测试数据
psql -h 192.168.1.11 -U postgres -c "DROP DATABASE IF EXISTS techtrade_test;"