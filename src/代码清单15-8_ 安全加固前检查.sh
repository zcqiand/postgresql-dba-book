# 1. 备份当前配置文件
cp $PGDATA/pg_hba.conf $PGDATA/pg_hba.conf.backup.$(date +%Y%m%d)
cp $PGDATA/postgresql.conf $PGDATA/postgresql.conf.backup.$(date +%Y%m%d)

# 2. 检查当前SSL状态
psql -c "SHOW ssl;"

# 3. 检查当前认证方式
psql -c "SELECT name, setting FROM pg_settings WHERE name = 'password_encryption';"

# 4. 查看当前活跃连接数（加固期间确认无关键业务连接）
psql -c "SELECT count(*) FROM pg_stat_activity WHERE state = 'active';"