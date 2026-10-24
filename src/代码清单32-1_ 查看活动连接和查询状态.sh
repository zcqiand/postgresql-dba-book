# 查看当前活动连接和查询状态
psql -U postgres -c "SELECT pid, usename, application_name, state, query_start, now() - query_start AS duration FROM pg_stat_activity WHERE state != 'idle' ORDER BY duration DESC;"

# 查看等待事件（锁等待/IO等待等）
psql -U postgres -c "SELECT pid, wait_event_type, wait_event, pg_blocking_pids(pid) AS blocked_by FROM pg_stat_activity WHERE wait_event_type IS NOT NULL;"

# 查看最近错误日志（Linux）
tail -100 /var/log/postgresql/postgresql-18-main.log | grep -i error

# 查看pg_wal目录下的WAL状态
psql -U postgres -c "SELECT pg_current_wal_lsn(), pg_wal_lsn_diff(pg_current_wal_lsn(), '0/0'::pg_lsn) AS wal_difference;"