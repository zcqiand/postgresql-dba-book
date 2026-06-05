# TechTrade 主库故障恢复操作
# 注意：pg_rewind需要源库开启wal_log_hints或full_page_writes

# 1. 恢复网络连接
iptables -F
echo "网络已恢复" >> /tmp/failover_test.log

# 2. 停止旧主节点
pg_ctl -D /var/lib/pgsql/18/data stop -mf

# 3. 执行 pg_rewind 恢复旧主节点
pg_rewind -D /var/lib/pgsql/18/data \
  --source-server="host=pg-standby port=5432 dbname=postgres user=postgres"
echo "pg_rewind 完成" >> /tmp/failover_test.log

# 4. 配置恢复参数
cat > /var/lib/pgsql/18/data/postgresql.auto.conf << 'EOF'
primary_conninfo = 'host=pg-standby port=5432 user=postgres application_name=pg-primary'
recovery_target_timeline = 'latest'
EOF

touch /var/lib/pgsql/18/data/recovery.signal

# 5. 启动旧主节点作为备节点
pg_ctl -D /var/lib/pgsql/18/data start

# 6. 更新 Patroni 集群成员状态
patronictl reload techtrade-cluster --member=pg-primary
echo "Patroni 配置已重新加载" >> /tmp/failover_test.log