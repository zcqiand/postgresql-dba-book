# 1. 验证SSL连接（应该成功）
psql "host=localhost dbname=techtrade user=app_readonly \
      sslmode=require password='TechTrade_ReadOnly_2026!'" \
      -c "SELECT ssl_is_used, ssl_version FROM pg_stat_ssl WHERE pid = pg_backend_pid();"

# 2. 验证非SSL连接（应该被拒绝）
psql "host=localhost dbname=techtrade user=app_readonly \
      sslmode=disable password='TechTrade_ReadOnly_2026!'" 2>&1 || echo "非SSL连接已被正确拒绝"

# 3. 验证SSL连接状态
psql -c "SELECT datname, usename, ssl, ssl_version, client_addr
         FROM pg_stat_ssl s JOIN pg_stat_activity a ON s.pid = a.pid
         WHERE a.datname = 'techtrade';"

# 4. 检查密码加密方式
psql -c "SELECT rolname, CASE WHEN rolpassword LIKE 'scram-sha-256%' THEN 'SCRAM-SHA-256'
         WHEN rolpassword LIKE 'md5%' THEN 'MD5'
         ELSE '其他' END AS encryption
         FROM pg_authid WHERE rolcanlogin;"