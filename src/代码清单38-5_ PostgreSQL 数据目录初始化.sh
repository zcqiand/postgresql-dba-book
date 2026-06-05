# 创建 PostgreSQL 集群数据目录
sudo -u postgres /usr/lib/postgresql/18/bin/initdb -D /var/lib/postgresql/18/main

# 创建 WAL 归档目录（用于故障后的数据恢复验证）
sudo -u postgres mkdir -p /var/lib/postgresql/18/main/wal_archive
sudo -u postgres chmod 700 /var/lib/postgresql/18/main

# 配置 pg_hba.conf 允许复制连接
# 方式一：追加到 pg_hba.conf 末尾
sudo -u postgres bash -c 'cat >> /var/lib/postgresql/18/main/pg_hba.conf' <<'EOF'

# Patroni 复制连接
host all all 0.0.0.0/0 md5
host replication repl_user 0.0.0.0/0 md5
host all all ::0/0 md5
EOF

sudo chown -R postgres:postgres /var/lib/postgresql/18/main