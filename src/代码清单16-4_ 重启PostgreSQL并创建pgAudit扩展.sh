# 重启 PostgreSQL 使 pgAudit 加载生效
sudo systemctl restart postgresql

# 验证 pgAudit 是否加载成功
sudo -u postgres psql -c "SHOW shared_preload_libraries;"
# 预期输出：pgaudit

# 创建 pgAudit 扩展
sudo -u postgres psql -c "CREATE EXTENSION IF NOT EXISTS pgaudit;"

# 验证扩展已安装
sudo -u postgres psql -c "SELECT extname, extversion FROM pg_extension WHERE extname = 'pgaudit';"
# 预期输出：pgaudit | 1.7