# 使用 pg_rewind 同步备库
pg_ctl stop -D /var/lib/postgresql/18/replica
pg_rewind -D /var/lib/postgresql/18/replica --source-server='host=localhost port=5432 user=postgres'
pg_ctl start -D /var/lib/postgresql/18/replica