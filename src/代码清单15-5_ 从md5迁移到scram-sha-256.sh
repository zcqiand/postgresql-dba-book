# 1. 设置密码加密方式（postgresql.conf）
password_encryption = scram-sha-256    # 默认值已改为scram-sha-256（PG 18）

# 2. 重新设置所有用户密码（使新密码使用SCRAM存储）
psql -c "ALTER USER app_user PASSWORD '<新密码>';"

# 3. 检查密码加密方式
psql -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolname = 'app_user';"
# scram-sha-256开头的表示已使用SCRAM存储