# 在备节点 pg-standby 上执行

# 1. 停止备节点
sudo systemctl stop postgresql

# 2. 创建备份目录
sudo mkdir -p /var/lib/postgresql/18/main/backup
sudo chown postgres:postgres /var/lib/postgresql/18/main/backup

# 3. 使用 pg_basebackup 创建基础备份
sudo -u postgres pg_basebackup -h 192.168.56.101 -U replicator -D /var/lib/postgresql/18/main/backup -P -Xs -R

# 4. 将备份移动到数据目录
sudo rm -rf /var/lib/postgresql/18/main/data
sudo mv /var/lib/postgresql/18/main/backup /var/lib/postgresql/18/main/data
sudo chown -R postgres:postgres /var/lib/postgresql/18/main/data

# 5. 配置 standby.signal（开启备节点模式）
sudo -u postgres touch /var/lib/postgresql/18/main/data/standby.signal

# 6. 配置 primary_conninfo（连接主节点信息）
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=192.168.56.101 port=5432 user=replicator password=<你的复制密码> application_name=standby1';"

# 7. 启动备节点
sudo systemctl start postgresql