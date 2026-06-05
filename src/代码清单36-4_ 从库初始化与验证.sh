# 停止从库 PostgreSQL
sudo systemctl stop postgresql-18

# 使用 pg_basebackup 从主库拉取基础备份
sudo -u postgres pg_basebackup -h 192.168.1.101 -U replicator -D /var/lib/postgresql/18/main -P -Xs -R

# 配置从库的 postgresql.conf
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=192.168.1.101 port=5432 user=replicator password=<你的密码> application_name=replica1';"
# replica2 节点的 application_name 改为 replica2

# 启动从库
sudo systemctl start postgresql-18

# 验证复制状态
sudo -u postgres psql -c "SELECT client_addr, state, sent_lsn, write_lsn, flush_lsn, replay_lsn FROM pg_stat_replication;"