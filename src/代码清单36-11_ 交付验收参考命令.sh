# 1. 验证流复制状态
sudo -u postgres psql -c "SELECT client_addr, state, sent_lsn, replay_lsn FROM pg_stat_replication;"

# 2. 验证 PgBouncer 连接池
psql -h 127.0.0.1 -p 6432 -U app_user -d techtrade -c "SHOW POOLS;"

# 3. 验证 HAProxy 后端状态
echo "show stat" | nc -q 1 127.0.0.1 5434 | cut -d',' -f1,2,18

# 4. 查看 Prometheus 指标
curl -s http://localhost:9187/metrics | grep "^pg_" | head -20

# 5. 执行 pgbench 压测
sudo -u postgres pgbench -c 8 -j 4 -T 60 techtrade