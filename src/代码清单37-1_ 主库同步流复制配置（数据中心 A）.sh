# 编辑 postgresql.conf
sudo -u postgres psql -c "ALTER SYSTEM SET wal_level = replica;"
sudo -u postgres psql -c "ALTER SYSTEM SET max_wal_senders = 10;"
sudo -u postgres psql -c "ALTER SYSTEM SET max_replication_slots = 10;"
sudo -u postgres psql -c "ALTER SYSTEM SET wal_keep_size = 2GB;"
sudo -u postgres psql -c "ALTER SYSTEM SET synchronous_commit = on;"
sudo -u postgres psql -c "ALTER SYSTEM SET synchronous_standby_names = 'standby1,standby2';"

# 编辑 pg_hba.conf，添加从库连接权限
echo "host  replication  replicator  192.168.1.0/24  scram-sha-256" | sudo tee -a /etc/postgresql/18/main/pg_hba.conf
echo "host  all  postgres  192.168.1.0/24  scram-sha-256" | sudo tee -a /etc/postgresql/18/main/pg_hba.conf

# 创建复制账号
sudo -u postgres psql -c "CREATE USER replicator WITH REPLICATION ENCRYPTED PASSWORD 'repl_password_2024';"

# 创建复制槽（确保从库宕机期间 WAL 不被清理）
sudo -u postgres psql -c "SELECT pg_create_physical_replication_slot('standby1', true);"
sudo -u postgres psql -c "SELECT pg_create_physical_replication_slot('standby2', true);"

# 重启 PostgreSQL 使配置生效
sudo systemctl restart postgresql-18