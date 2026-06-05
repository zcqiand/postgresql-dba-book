# 如需回退 pgAudit 配置（风险等级：中）
sudo -u postgres psql << 'EOSQL'
-- 关闭审计
ALTER SYSTEM SET pgaudit.log = 'none';
-- 移除共享预加载库
ALTER SYSTEM SET shared_preload_libraries = '';
SELECT pg_reload_conf();
EOSQL

# 重启生效
sudo systemctl restart postgresql

# 卸载扩展（可选）
sudo -u postgres psql -c "DROP EXTENSION IF EXISTS pgaudit;"