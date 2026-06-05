# 1. 切换到 postgres 用户，用 peer 认证连接
sudo -u postgres psql

# 2. 在 psql 交互式命令行里执行
postgres=# SELECT version();
# 预期输出：PostgreSQL 18.4 ... on x86_64-pc-linux-gnu ...

postgres=# \l    # 列出所有数据库（相当于 MySQL 的 SHOW DATABASES）
postgres=# \q    # 退出 psql

# 3. 用 TCP/IP 方式连接（验证网络端口可访问）
psql -U postgres -h localhost -d postgres