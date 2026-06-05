# 在第三台服务器 pg-witness 上执行

# 1. 安装 PostgreSQL（最小化安装即可）
sudo apt-get install -y postgresql-18

# 2. 创建仲裁目录
sudo mkdir -p /var/lib/postgresql/18/witness
sudo chown postgres:postgres /var/lib/postgresql/18/witness

# 3. 初始化空数据库
sudo -u postgres /usr/lib/postgresql/18/bin/initdb -D /var/lib/postgresql/18/witness

# 4. 配置 wal_level = 'logical'（仲裁节点需要logical支持）
echo "wal_level = 'logical'" | sudo tee -a /var/lib/postgresql/18/witness/postgresql.conf

# 5. 启动仲裁节点
sudo -u postgres /usr/lib/postgresql/18/bin/pg_ctl -D /var/lib/postgresql/18/witness start

# 6. 创建复制槽（供Patroni使用）
sudo -u postgres psql -c "SELECT pg_create_physical_replication_slot('patroni_slot');"