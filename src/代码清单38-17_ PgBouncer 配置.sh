# 安装 PgBouncer
sudo apt install -y pgbouncer

# 配置 PgBouncer
cat | sudo tee /etc/pgbouncer/pgbouncer.ini > /dev/null <<'EOF'
[databases]
postgres = host=127.0.0.1 port=5432 dbname=postgres

[pgbouncer]
pool_mode = transaction
max_client_conn = 500
default_pool_size = 25
listen_port = 6432
listen_addr = 0.0.0.0
auth_type = md5
auth_file = /etc/pgbouncer/userlist.txt
log_connections = 1
server_connect_timeout = 15s
EOF

# 提取 PostgreSQL 用户密码到 userlist.txt
sudo -u postgres psql -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolcanlogin;" | \
  sudo tee /etc/pgbouncer/userlist.txt

sudo systemctl enable pgbouncer
sudo systemctl restart pgbouncer