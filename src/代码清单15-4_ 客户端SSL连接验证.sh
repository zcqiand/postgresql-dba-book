# 使用sslmode验证连接加密状态
# sslmode=require：要求SSL连接
psql "host=localhost dbname=techtrade user=postgres sslmode=require" \
    -c "SELECT ssl_is_used, ssl_version, ssl_cipher FROM pg_stat_ssl WHERE pid = pg_backend_pid();"

# 输出示例：
# ssl_is_used | ssl_version |        ssl_cipher
# ------------+-------------+----------------------------
# t           | TLSv1.3     | TLS_AES_256_GCM_SHA384