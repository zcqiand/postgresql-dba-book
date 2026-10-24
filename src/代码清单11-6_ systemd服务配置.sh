# 创建 systemd 服务文件
sudo tee /etc/systemd/system/pgbouncer.service << 'EOF'
[Unit]
Description=PgBouncer Connection Pool Service for PostgreSQL
After=network.target postgresql.service

[Service]
Type=forking
User=postgres
Group=postgres
ExecStart=/usr/sbin/pgbouncer /etc/pgbouncer/pgbouncer.ini
ExecReload=/bin/kill -HUP $MAINPID
Restart=on-failure
RestartSec=5s

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl start pgbouncer
sudo systemctl enable pgbouncer