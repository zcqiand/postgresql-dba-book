# 安装 pg_repack 扩展
sudo apt install postgresql-18-repack

# 在数据库中创建扩展
sudo -u postgres psql -c "CREATE EXTENSION repack;"

# 在线重建表（仅需要短暂锁表）
# --no-order：不按特定顺序排列，速度更快
pg_repack --no-order -d techtrade -t orders

# 重建指定索引
pg_repack -d techtrade -i idx_orders_status