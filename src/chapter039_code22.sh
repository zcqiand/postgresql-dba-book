# 1. 在异地备节点执行提升
sudo -u postgres psql -c "SELECT pg_promote();"

# 2. 验证提升状态
sudo -u postgres psql -c "SELECT pg_is_in_recovery();"

# 3. 路由应用连接指向新主节点
# 更新 HAProxy 配置或应用连接字符串