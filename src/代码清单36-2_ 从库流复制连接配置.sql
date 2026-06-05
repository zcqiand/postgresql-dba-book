-- 在 postgresql.conf 中设置：
primary_conninfo = 'host=192.168.1.101 port=5432 user=replicator password=<你的密码> application_name=replica1'

-- 使用 pg_basebackup 初始化从库：
-- pg_basebackup -h 192.168.1.101 -U replicator -D /var/lib/postgresql/18/main -P -Xs