# SSL参数属于postmaster级别，需要重启（不是reload）
sudo systemctl restart postgresql

# 验证SSL是否启用
psql -c "SHOW ssl;"
# 预期输出： on

psql -c "SHOW ssl_cert_file;"
# 预期输出： /etc/postgresql/18/main/ssl/server.crt