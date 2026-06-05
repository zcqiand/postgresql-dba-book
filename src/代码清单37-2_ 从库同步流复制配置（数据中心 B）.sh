# 使用 pg_basebackup 初始化从库
pg_basebackup -h 192.168.1.101 -U replicator -D /var/lib/postgresql/18/main \
    -P -Xs -Fp -R -S standby1

# 编辑 postgresql.conf，添加从库配置
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=192.168.1.101 port=5432 user=replicator password=repl_password_2024 application_name=standby1';"
sudo -u postgres psql -c "ALTER SYSTEM SET hot_standby = on;"
sudo -u postgres psql -c "ALTER SYSTEM SET max_standby_streaming_delay = 30s;"

# 重启从库 PostgreSQL
sudo systemctl restart postgresql-18