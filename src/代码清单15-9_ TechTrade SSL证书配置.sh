# 创建TechTrade专用证书目录
sudo mkdir -p /etc/postgresql/18/main/ssl
cd /etc/postgresql/18/main/ssl

# 生成TechTrade数据库服务器私钥
sudo openssl genrsa -out server.key 2048
sudo chmod 600 server.key
sudo chown postgres:postgres server.key

# 生成TechTrade自签名证书（开发环境）
sudo openssl req -new -key server.key -days 365 \
    -out server.crt -x509 \
    -subj "/C=CN/ST=Beijing/L=Beijing/O=TechTrade/CN=pg-primary.techtrade.internal"

sudo chown postgres:postgres server.crt

# 验证证书
sudo openssl x509 -in server.crt -text -noout | head -10