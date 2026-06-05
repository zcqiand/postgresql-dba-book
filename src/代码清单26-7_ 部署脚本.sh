#!/bin/bash
# TechTrade 读写分离架构自动化部署脚本
# 依赖: PostgreSQL 18.4, PgBouncer 1.23+, HAProxy 2.x

set -e

ADMIN_USER="pgbouncer_admin"
ADMIN_PASS="techtrade_secret"
APP_USER="app_user"
APP_PASS="app_user_pass"
DB_NAME="techtrade"

echo "=== Step 1: 配置 PgBouncer ==="
sudo tee /etc/pgbouncer/pgbouncer.ini > /dev/null << 'EOF'
[databases]
techtrade_master = host=pg-master port=5432 dbname=techtrade
techtrade_replica = host=pg-replica1 port=5432 dbname=techtrade

[pgbouncer]
listen_addr = 127.0.0.1
listen_port = 6432
auth_type = md5
auth_file = /etc/pgbouncer/userlist.txt
admin_users = pgbouncer_admin
pool_mode = transaction
max_client_conn = 2000
default_pool_size = 100
server_round_robin = 1
idle_timeout = 600
EOF

echo "=== Step 2: 配置 HAProxy ==="
sudo tee /etc/haproxy/haproxy.cfg > /dev/null << 'EOF'
global
    log /dev/log local0
    daemon
    maxconn 4096

defaults
    mode tcp
    option tcplog
    option dontlognull
    option redispatch

listen techtrade_write
    bind *:5433
    option pgsql-check user haproxy_check
    server master pg-master:5432 check inter 3s rise 2 fall 3 weight 100

listen techtrade_read
    bind *:5434
    option pgsql-check user haproxy_check
    server replica1 pg-replica1:5432 check inter 3s rise 2 fall 3 weight 50
    server replica2 pg-replica2:5432 check inter 3s rise 2 fall 3 weight 50

listen stats
    bind *:8404
    mode http
    stats enable
    stats uri /stats
EOF

echo "=== Step 3: 启动服务 ==="
sudo systemctl restart pgbouncer
sudo systemctl restart haproxy

echo "=== 部署完成 ==="
echo "写操作入口: localhost:5433"
echo "读操作入口: localhost:5434"
echo "管理界面:   http://localhost:8404/stats"