# 在主节点 pg-primary 上执行

# 1. 创建复制用户
sudo -u postgres psql -c "CREATE ROLE replicator WITH REPLICATION LOGIN ENCRYPTED PASSWORD '<你的复制密码>';"

# 2. 配置 pg_hba.conf，添加复制用户访问权限
# 在 pg_hba.conf 末尾添加：
host     all             all             192.168.56.102/32        scram-sha-256
host     replication     replicator      192.168.56.102/32        scram-sha-256

# 3. 配置 postgresql.conf
sudo -u postgres psql -c "ALTER SYSTEM SET listen_addresses = '*';"
sudo -u postgres psql -c "ALTER SYSTEM SET wal_level = 'replica';"
sudo -u postgres psql -c "ALTER SYSTEM SET max_wal_senders = 10;"
sudo -u postgres psql -c "ALTER SYSTEM SET wal_keep_size = '1GB';"
sudo -u postgres psql -c "ALTER SYSTEM SET hot_standby = on;"

# 4. 重载配置
sudo -u postgres psql -c "SELECT pg_reload_conf();"