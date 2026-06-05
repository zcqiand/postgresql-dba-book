# Ubuntu/Debian 安装 HAProxy 2.x
sudo apt-get update
sudo apt-get install -y haproxy=2:*

# 验证 HAProxy 版本
haproxy -v

# 创建 PostgreSQL 健康检查用户
sudo -u postgres psql -c "CREATE USER haproxy_check WITH PASSWORD 'haproxy_secret';"
sudo -u postgres psql -c "GRANT USAGE ON SCHEMA pg_catalog TO haproxy_check;"

# 启动 HAProxy
sudo systemctl enable haproxy
sudo systemctl start haproxy