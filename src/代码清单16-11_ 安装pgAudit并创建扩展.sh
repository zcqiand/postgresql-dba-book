# 安装 pgAudit 扩展包
sudo apt install -y postgresql-18-pgaudit

# 配置共享预加载库
sudo -u postgres psql -c "ALTER SYSTEM SET shared_preload_libraries = 'pgaudit';"

# 重启 PostgreSQL（风险等级：高，会断开所有连接）
sudo systemctl restart postgresql

# 创建扩展
sudo -u postgres psql -c "CREATE EXTENSION IF NOT EXISTS pgaudit;"

# 验证安装
sudo -u postgres psql -c "SELECT extname, extversion FROM pg_extension WHERE extname = 'pgaudit';"