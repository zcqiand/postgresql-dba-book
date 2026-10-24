# 启动 Grafana（默认账号 admin/admin）
docker run -d \
  --name grafana \
  -p 3000:3000 \
  -e GF_SECURITY_ADMIN_USER=admin \
  -e GF_SECURITY_ADMIN_PASSWORD=你的Grafana密码 \
  -e GF_USERS_ALLOW_SIGN_UP=false \
  grafana/grafana:11.0.0