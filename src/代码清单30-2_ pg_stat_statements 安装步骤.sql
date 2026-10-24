-- 步骤1：在 postgresql.conf 中添加 shared_preload_libraries
-- 这个配置需要重启数据库才能生效
-- 编辑 postgresql.conf
sudo nano /etc/postgresql/18/main/postgresql.conf

-- 添加或修改这一行：
shared_preload_libraries = 'pg_stat_statements'

# 步骤2：重启数据库
sudo systemctl restart postgresql

# 步骤3：重启后，在目标数据库创建扩展
\c identity_saas
CREATE EXTENSION pg_stat_statements;

# 步骤4：验证安装成功
SELECT extname, extversion FROM pg_extension WHERE extname = 'pg_stat_statements';