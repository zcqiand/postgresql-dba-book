# 启动备节点
sudo systemctl start postgresql

# 验证1：在备节点检查是否处于恢复模式
# 在备节点上执行 psql
sudo -u postgres psql -c "SELECT pg_is_in_recovery();"
-- 结果应为 t（true），表示这是备节点

# 验证2：在主节点检查复制连接
# 在主节点上执行
sudo -u postgres psql -c "
SELECT pid, application_name, client_addr, state, sync_state
FROM pg_stat_replication;
"
-- 正常情况下应看到一行记录，state = streaming