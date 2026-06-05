# 安装 postgres_exporter（用于采集 PostgreSQL 指标）
wget https://github.com/prometheus-community/postgres_exporter/releases/download/v0.15.0/postgres_exporter-0.15.0.linux-amd64.tar.gz
tar -xzf postgres_exporter-0.15.0.linux-amd64.tar.gz
sudo mv postgres_exporter /usr/local/bin/

# 创建 systemd 服务（/etc/systemd/system/postgres_exporter.service）
[Unit]
Description=PostgreSQL Prometheus Exporter
After=network.target

[Service]
User=postgres
Environment="DATA_SOURCE_NAME=postgresql://app_user:<你的密码>@localhost:6432/techtrade?sslmode=disable"
ExecStart=/usr/local/bin/postgres_exporter --web.listen-address=:9187
Restart=on-failure

[Install]
WantedBy=multi-user.target

sudo systemctl enable postgres_exporter
sudo systemctl start postgres_exporter

# 验证指标采集
curl http://localhost:9187/metrics | grep "pg_stat_database"