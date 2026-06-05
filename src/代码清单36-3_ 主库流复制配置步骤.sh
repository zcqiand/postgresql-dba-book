# 编辑 postgresql.conf
sudo -u postgres psql -c "ALTER SYSTEM SET wal_level = replica;"
sudo -u postgres psql -c "ALTER SYSTEM SET max_wal_senders = 5;"
sudo -u postgres psql -c "ALTER SYSTEM SET wal_keep_size = 1GB;"
sudo -u postgres psql -c "ALTER SYSTEM SET max_replication_slots = 5;"

# 编辑 pg_hba.conf，添加复制账号权限
echo "host  replication  replicator  192.168.1.0/24  scram-sha-256" | sudo tee -a /etc/postgresql/18/main/pg_hba.conf

# 重启 PostgreSQL 使配置生效
sudo systemctl restart postgresql-18

# 创建复制账号
sudo -u postgres psql -c "CREATE USER replicator WITH REPLICATION ENCRYPTED PASSWORD '<你的密码>';"