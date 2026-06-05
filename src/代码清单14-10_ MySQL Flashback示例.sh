# 停止 PostgreSQL
pg_ctl stop -D $PGDATA

# 确认数据目录状态
ls -la $PGDATA/recovery.signal
cat $PGDATA/postgresql.auto.conf

# 启动 PostgreSQL（自动进入恢复模式）
pg_ctl start -D $PGDATA

# 查看日志确认恢复状态
tail -f $PGDATA/log/*.log