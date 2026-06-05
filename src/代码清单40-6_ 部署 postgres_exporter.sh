# 40.3-e: 部署 postgres_exporter（兼容 PostgreSQL 18）
# 下载并配置 postgres_exporter
wget https://github.com/prometheus-community/postgres_exporter/releases/download/v0.15.0/postgres_exporter-0.15.0.linux-amd64.tar.gz
tar -xzf postgres_exporter-0.15.0.linux-amd64.tar.gz
sudo mv postgres_exporter /usr/local/bin/

# 创建 systemd 服务
sudo tee /etc/systemd/system/postgres_exporter.service > /dev/null <<'EOF'
[Unit]
Description=PostgreSQL Exporter
After=network.target

[Service]
User=postgres
ExecStart=/usr/local/bin/postgres_exporter \
    --collector.postgresql.stat_user_functions=auto \
    --collector.postgresql.catalog_pg_stat_statements=auto \
    --web.listen-address=localhost:9187
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable postgres_exporter
sudo systemctl start postgres_exporter