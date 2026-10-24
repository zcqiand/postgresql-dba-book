# 使用 pg_rewind 将旧主节点恢复为备节点
# 注意：pg_rewind需要源库开启wal_log_hints或full_page_writes

# 1. 确保旧主节点已停止
pg_ctl -D /var/lib/pgsql/18/data stop -mf

# 2. 检查集群配置，获取新主节点信息
patronictl list techtrade-cluster

# 3. 在旧主节点上执行 pg_rewind
pg_rewind -D /var/lib/pgsql/18/data \
  --source-server="host=pg-standby port=5432 dbname=postgres user=postgres"

# 4. 创建 recovery signal 文件
touch /var/lib/pgsql/18/data/recovery.signal

# 5. 修改 postgresql.auto.conf，指向新主节点
cat >> /var/lib/pgsql/18/data/postgresql.auto.conf << 'EOF'
primary_conninfo = 'host=pg-standby port=5432 user=postgres application_name=pg-primary'
recovery_target_timeline = 'latest'
EOF

# 6. 启动旧主节点作为备节点
pg_ctl -D /var/lib/pgsql/18/data start

# 7. 验证数据同步状态
psql -h /var/run/postgresql -c "SELECT * FROM pg_stat_replication;"