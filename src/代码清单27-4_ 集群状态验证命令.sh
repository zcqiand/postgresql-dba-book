# 验证 Patroni 集群状态和数据同步

# 1. 查看集群当前拓扑
patronictl list techtrade-cluster
# 预期输出：
# Cluster: techtrade-cluster (8976543210)
#         Member         | Role    | State   | TL    | Lag in MB
#         ----------------+---------+---------+-------+------------
#         pg-standby     | Leader  | running | 12346 |
#         pg-primary     | Standby | running | 12346 | 0.0

# 2. 验证数据复制状态
psql -h /var/run/postgresql -c "SELECT client_addr, state, sent_lsn, write_lsn, flush_lsn, replay_lsn FROM pg_stat_replication;"

# 3. 检查复制延迟
psql -h /var/run/postgresql -c "SELECT * FROM pg_stat_replication ORDER BY sync_state, reply_time;"

# 4. 验证数据一致性
psql -h /var/run/postgresql -d techtrade_db -c "SELECT count(*) FROM orders WHERE created_at > now() - interval '1 hour';"