# 在异地备节点 pg-dr 上执行

# 1. 停止PostgreSQL
sudo systemctl stop postgresql

# 2. 创建备份目录
sudo mkdir -p /var/lib/postgresql/18/backup

# 3. 从主节点获取基础备份
sudo -u postgres pg_basebackup -h 192.168.56.101 -U replicator -D /var/lib/postgresql/18/backup -P -Xs -R -c fast

# 4. 移动到数据目录
sudo mv /var/lib/postgresql/18/backup /var/lib/postgresql/18/main
sudo chown -R postgres:postgres /var/lib/postgresql/18/main

# 5. 配置异步复制（不设置 synchronous_standby_names 默认为异步）
sudo -u postgres touch /var/lib/postgresql/18/main/standby.signal
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=192.168.56.101 port=5432 user=replicator password=<密码> application_name=dr-standby';"

# 6. 启动异地备节点
sudo systemctl start postgresql