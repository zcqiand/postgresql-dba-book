# 查看 PgBouncer 状态
sudo systemctl status pgbouncer

# 连接管理控制台
psql -h 127.0.0.1 -p 6432 -U postgres pgbouncer

# 查看连接统计
pgbouncer=# SHOW POOLS;
pgbouncer=# SHOW STATS;