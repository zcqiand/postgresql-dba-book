# 安装 PgBouncer
sudo apt-get install -y pgbouncer=1.23*

# 验证版本
pgbouncer --version

# 创建 PgBouncer 配置目录
sudo mkdir -p /etc/pgbouncer /var/log/pgbouncer

# 创建 PgBouncer 用户认证文件
sudo tee /etc/pgbouncer/userlist.txt > /dev/null << 'EOF'
"pgbouncer_admin" "pgbouncer_secret_hash"
"app_user" "app_user_password_hash"
EOF

# 启动 PgBouncer
sudo systemctl enable pgbouncer
sudo systemctl restart pgbouncer

# 验证 PgBouncer 管理界面
psql -h 127.0.0.1 -p 6432 -U pgbouncer_admin -c "SHOW VERSION;"