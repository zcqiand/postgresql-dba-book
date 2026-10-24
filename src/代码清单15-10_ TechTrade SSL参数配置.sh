# 使用ALTER SYSTEM修改参数（推荐方式）
psql << 'EOF'
ALTER SYSTEM SET ssl = on;
ALTER SYSTEM SET ssl_cert_file = '/etc/postgresql/18/main/ssl/server.crt';
ALTER SYSTEM SET ssl_key_file = '/etc/postgresql/18/main/ssl/server.key';
ALTER SYSTEM SET ssl_min_protocol_version = 'TLSv1.2';
ALTER SYSTEM SET password_encryption = 'scram-sha-256';
EOF

# 重启PostgreSQL（SSL参数需要重启）
sudo systemctl restart postgresql

# 验证SSL配置
psql -c "SELECT name, setting FROM pg_settings WHERE name LIKE 'ssl%' ORDER BY name;"