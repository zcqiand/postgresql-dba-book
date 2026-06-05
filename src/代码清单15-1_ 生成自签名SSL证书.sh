# 创建证书存放目录
sudo mkdir -p /etc/postgresql/18/main/ssl
cd /etc/postgresql/18/main/ssl

# 生成私钥（2048位RSA，生产环境建议4096位）
sudo openssl genrsa -out server.key 2048

# 修改私钥权限（仅postgres用户可读）
sudo chmod 600 server.key
sudo chown postgres:postgres server.key

# 生成自签名证书（有效期365天）
sudo openssl req -new -key server.key -days 365 \
    -out server.crt -x509 \
    -subj "/C=CN/ST=Beijing/L=Beijing/O=TechTrade/CN=pg-primary"

# 修改证书权限
sudo chown postgres:postgres server.crt