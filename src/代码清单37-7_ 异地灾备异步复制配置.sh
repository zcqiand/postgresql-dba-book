# 异地灾备采用异步流复制，配置与同步类似，但无需等待从库确认

# 主库配置（异步模式）
sudo -u postgres psql -c "ALTER SYSTEM SET synchronous_commit = off;"
sudo -u postgres psql -c "ALTER SYSTEM SET synchronous_standby_names = '';"

# 异地灾备库初始化
pg_basebackup -h 192.168.1.101 -U replicator -D /var/lib/postgresql/18/main \
    -P -Xs -Fp -R -S remote_standby

# 异地灾备库 postgresql.conf
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=192.168.1.101 port=5432 user=replicator password=repl_password_2024 application_name=remote_standby';"
sudo -u postgres psql -c "ALTER SYSTEM SET hot_standby = on;"
sudo -u postgres psql -c "ALTER SYSTEM SET recovery_target_timeline = 'latest';"