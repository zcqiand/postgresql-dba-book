# 在所有 PostgreSQL 节点（pg-node1/pg-node2/pg-node3）上安装 Patroni 4.x
pip install patroni[etcd]==4.5.4

# 创建 PostgreSQL 数据目录并授权
sudo mkdir -p /var/lib/postgresql/18.4/data
sudo chown -R postgres:postgres /var/lib/postgresql
sudo mkdir -p /var/log/patroni
sudo chown postgres:postgres /var/log/patroni
sudo mkdir -p /archive
sudo chown postgres:postgres /archive

# 创建 Patroni systemd 服务文件（在所有节点执行）
sudo tee /etc/systemd/system/patroni.service > /dev/null << 'EOF'
[Unit]
Description=Patroni PostgreSQL HA service
Requires=postgresql.service
After=postgresql.service network.target

[Service]
Type=forking
User=postgres
Group=postgres
ExecStart=/usr/local/bin/patroni /etc/patroni/patroni.yml
ExecReload=/bin/kill -HUP $MAINPID
KillMode=process
TimeoutIgnoreSIGKILL=yes
Restart=no

[Install]
WantedBy=multi-user.target
EOF

# 启动 Patroni 服务（所有节点）- 顺序：pg-node1 -> pg-node2 -> pg-node3
# node1（192.168.1.11）- 将作为初始 leader
sudo systemctl daemon-reload
sudo systemctl enable patroni
sudo systemctl start patroni

# 等待 Patroni 初始化完成（约 10-15 秒）
sleep 15

# 在任意节点验证集群状态
patronictl list
# 期望输出显示 pg-node1 为 leader，pg-node2 和 pg-node3 为 replica（async 或 sync）
<!-- src:kp-025-03 -->

# 查看初始化后的配置
patronictl show-config
# 输出应显示当前的 TTL、loop_wait 等参数
<!-- src:kp-025-03 -->