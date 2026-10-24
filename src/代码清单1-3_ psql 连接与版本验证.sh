# 切换到 postgres 用户（PostgreSQL默认管理员）
sudo -u postgres -i

# 使用 psql 连接到默认的 postgres 数据库
# psql 的格式：psql -U 用户名 -d 数据库名
psql

# 在 psql 中执行以下命令验证版本
SELECT version();