# 监控 PgBouncer 连接数
watch -n 1 'psql -h 127.0.0.1 -p 6432 -U postgres pgbouncer -c "SHOW POOLS;"'

# 监控 PostgreSQL 实际连接数
psql -h 127.0.0.1 -U postgres -d techtarde -c "SELECT count(*) FROM pg_stat_activity WHERE backend_type = 'client backend';"

# 大促压测
pgbench -h pgbouncer-host -p 6432 -U techtarde_app -d techtarde -c 500 -j 10 -T 60