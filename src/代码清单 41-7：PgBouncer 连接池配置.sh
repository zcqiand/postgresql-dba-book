
# /etc/pgbouncer/pgbouncer.ini

[databases]
# 连接 PostgreSQL 主库
postgres = host=127.0.0.1 port=5432 dbname=techtrade

[pgbouncer]
# 连接池模式：事务模式更适合应用场景
pool_mode = transaction
max_client_conn = 1000               # 最大客户端连接
reserve_pool_size = 50              # 备用连接
reserve_pool_timeout = 3             # 备用连接超时（秒）
server_idle_timeout = 600            # 服务端空闲超时（秒）

# PostgreSQL 连接数配置（postgresql.conf）：
# max_connections = 300  （PgBouncer 会限制实际连接数）