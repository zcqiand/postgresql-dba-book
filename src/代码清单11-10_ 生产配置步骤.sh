# 连接到 PgBouncer 管理接口
psql -h 127.0.0.1 -p 6432 -U postgres pgbouncer


# 查看连接池状态
pgbouncer=# SHOW POOLS;

# 查看当前连接
pgbouncer=# SHOW CLIENTS;

# 查看服务器端连接
pgbouncer=# SHOW SERVERS;

# 查看统计信息
pgbouncer=# SHOW STATS;

# 查看配置
pgbouncer=# SHOW CONFIG;