# 创建 .pgpass 文件
# 格式：hostname:port:database:username:password
cat > ~/.pgpass << 'EOF'
# TechTrade 主库
10.0.1.10:5432:techtrade:dba_backup:<你的备份用户密码>
# TechTrade 备库1
10.0.1.11:5432:techtrade:dba_monitor:<你的监控用户密码>
# 本地管理连接
localhost:5432:*:postgres:<你的超级用户密码>
EOF

# 必须设置为 0600 权限，否则 psql 会忽略该文件
chmod 0600 ~/.pgpass

# 验证：不需要密码即可连接
psql -h 10.0.1.10 -U dba_backup -d techtrade -c "SELECT 1;"