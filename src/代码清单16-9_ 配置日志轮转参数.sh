sudo -u postgres psql << 'EOF'
-- 配置日志轮转（配合审计使用）
ALTER SYSTEM SET log_rotation_age = '1d';
ALTER SYSTEM SET log_rotation_size = '100MB';
ALTER SYSTEM SET log_filename = 'postgresql-%Y-%m-%d_%H%M%S.log';
-- 记录超过1秒的慢查询（补充pgAudit不记录SELECT参数的不足）
ALTER SYSTEM SET log_min_duration_statement = 1000;
SELECT pg_reload_conf();
EOF