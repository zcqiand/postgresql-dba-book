# 编辑 postgresql.conf
sudo nano /etc/postgresql/18/main/postgresql.conf

# 添加 shared_preload_libraries：
shared_preload_libraries = 'pg_stat_statements'

# 保存后重启数据库
sudo systemctl restart postgresql

# 验证配置生效
psql -c "SHOW shared_preload_libraries;"