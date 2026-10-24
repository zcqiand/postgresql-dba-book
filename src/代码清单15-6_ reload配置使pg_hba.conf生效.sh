# 方式一：使用pg_ctl
pg_ctl reload -D $PGDATA

# 方式二：使用SQL命令
psql -c "SELECT pg_reload_conf();"

# 方式三：使用systemctl
sudo systemctl reload postgresql