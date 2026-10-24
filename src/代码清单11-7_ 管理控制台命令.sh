# 连接管理接口
psql -h 127.0.0.1 -p 6432 -U postgres pgbouncer

# 常用命令
pgbouncer=# SHOW POOLS;     -- 连接池状态
pgbouncer=# SHOW CLIENTS;   -- 当前客户端连接
pgbouncer=# SHOW SERVERS;   -- 服务器端连接
pgbouncer=# SHOW STATS;     -- 统计信息
pgbouncer=# SHOW CONFIG;    -- 当前配置