# 备份默认配置
sudo cp /etc/pgbouncer/pgbouncer.ini /etc/pgbouncer/pgbouncer.ini.bak

# 创建生产配置
sudo tee /etc/pgbouncer/pgbouncer.ini << 'EOF'
[databases]
techtarde = host=127.0.0.1 port=5432 dbname=techtarde


[pgbouncer]
listen_addr = 0.0.0.0
listen_port = 6432
pool_mode = transaction
max_client_conn = 2000
default_pool_size = 50
min_pool_size = 10
reserve_pool_size = 10
reserve_pool_timeout = 3
server_idle_timeout = 600
server_connect_timeout = 30
server_login_retry = 15
log_connections = 0
log_disconnections = 0
log_pooler_errors = 1

auth_type = scram-sha-256
auth_file = /etc/pgbouncer/userlist.txt
admin_users = postgres
stats_users = prometheus
EOF