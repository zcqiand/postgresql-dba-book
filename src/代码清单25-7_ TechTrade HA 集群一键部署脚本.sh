#!/bin/bash
# TechTrade HA 集群一键部署脚本
# 使用方法：bash deploy_techtrade_ha.sh <node_type> <node_name>
# 示例：bash deploy_techtrade_ha.sh pg-node1 pg-node1

set -e

NODE_TYPE=$1  # etcd 或 pg-node
NODE_NAME=$2  # 节点名称

echo "========== TechTrade HA 集群部署 - ${NODE_NAME} =========="

if [ "$NODE_TYPE" == "etcd" ]; then
    echo ">>> 部署 etcd 节点: ${NODE_NAME}"

    # 下载并安装 etcd
    ETCD_VER=v3.5.12
    curl -L https://github.com/etcd-io/etcd/releases/download/${ETCD_VER}/etcd-${ETCD_VER}-linux-amd64.tar.gz -o /tmp/etcd-${ETCD_VER}-linux-amd64.tar.gz
    tar xzf /tmp/etcd-${ETCD_VER}-linux-amd64.tar.gz -C /tmp
    sudo cp /tmp/etcd-${ETCD_VER}-linux-amd64/etcd* /usr/local/bin/

    # 创建 etcd 用户和目录
    sudo useradd -m -s /bin/bash etcd || true
    sudo mkdir -p /var/lib/etcd
    sudo chown etcd:etcd /var/lib/etcd

    # 获取节点 IP
    NODE_IP=$(hostname -I | awk '{print $1}')
    echo ">>> 节点 IP: ${NODE_IP}"

    # 创建 etcd 配置
    sudo tee /etc/etcd/etcd.conf.yml > /dev/null << EOF
name: '${NODE_NAME}'
data-dir: '/var/lib/etcd'
listen-peer-urls: 'http://${NODE_IP}:2380'
listen-client-urls: 'http://${NODE_IP}:2379,http://127.0.0.1:2379'
initial-cluster: 'etcd-node1=http://192.168.1.101:2380,etcd-node2=http://192.168.1.102:2380,etcd-node3=http://192.168.1.103:2380'
initial-cluster-state: 'new'
initial-cluster-token: 'techtrade-etcd-cluster'
advertise-client-urls: 'http://${NODE_IP}:2379'
election-timeout: '1000'
heartbeat-interval: '100'
EOF

    # 创建 systemd 服务
    sudo tee /etc/systemd/system/etcd.service > /dev/null << 'EOF'
[Unit]
Description=etcd
After=network.target

[Service]
Type=notify
User=etcd
ExecStart=/usr/local/bin/etcd --config-file=/etc/etcd/etcd.conf.yml
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

    # 启动 etcd
    sudo systemctl daemon-reload
    sudo systemctl enable etcd
    sudo systemctl start etcd
    echo ">>> etcd 部署完成"

elif [ "$NODE_TYPE" == "pg-node" ]; then
    echo ">>> 部署 Patroni + PostgreSQL 节点: ${NODE_NAME}"

    # 获取节点 IP
    NODE_IP=$(hostname -I | awk '{print $1}')
    echo ">>> 节点 IP: ${NODE_IP}"

    # 定义角色对应的 IP（pg-node1=11, pg-node2=12, pg-node3=13）
    if [ "$NODE_NAME" == "pg-node1" ]; then
        NODE_NUM=11
    elif [ "$NODE_NAME" == "pg-node2" ]; then
        NODE_NUM=12
    else
        NODE_NUM=13
    fi

    # 创建 PostgreSQL 数据目录
    sudo mkdir -p /var/lib/postgresql/18.4/data
    sudo chown -R postgres:postgres /var/lib/postgresql
    sudo mkdir -p /var/log/patroni
    sudo chown postgres:postgres /var/log/patroni
    sudo mkdir -p /archive
    sudo chown postgres:postgres /archive

    # 创建 Patroni 配置
    sudo tee /etc/patroni/patroni.yml > /dev/null << EOF
scope: techtrade-db

dcs:
  driver: 'etcd'
  hosts: '192.168.1.101:2379,192.168.1.102:2379,192.168.1.103:2379'
  ttl: 30
  loop_wait: 10
  retry_timeout: 10
  maximum_lag_on_failover: 1048576

postgresql:
  data_dir: '/var/lib/postgresql/18.4/data'
  bin_dir: '/usr/lib/postgresql/18.4/bin'
  authentication:
    superuser:
      username: 'postgres'
      password: 'TechTrade_Secure_2026'
    replication:
      username: 'repl_user'
      password: 'TechTrade_Repl_2026'
    rewire:
      username: 'app_user'
      password: 'TechTrade_App_2026'
  parameters:
    listen_addresses: '0.0.0.0'
    port: 5432
    max_connections: 200
    shared_buffers: '2GB'
    work_mem: '64MB'
    max_worker_processes: 8
    wal_sender_timeout: '60s'
    wal_receiver_timeout: '60s'
    archive_mode: 'on'
    archive_command: 'test ! -f /archive/%f && cp %p /archive/%f'
    archive_directory: '/archive'
    max_replication_slots: 10
    wal_level: 'replica'
    hot_standby: 'on'
    max_standby_streaming_delay: '30s'

bootstrap:
  init_sql:
    - |
      CREATE DATABASE techtrade;
      GRANT ALL PRIVILEGES ON DATABASE techtrade TO app_user;

restapi:
  listen: '0.0.0.0:8008'
  connect_address: '${NODE_IP}:8008'

watchdog:
  mode: 'automatic'
  ttl: 30

log:
  level: 'INFO'
  format: '%(asctime)s %(levelname)s: %(message)s'
  file: '/var/log/patroni/patroni.log'
EOF

    # 创建 systemd 服务
    sudo tee /etc/systemd/system/patroni.service > /dev/null << 'EOF'
[Unit]
Description=Patroni PostgreSQL HA
Requires=postgresql.service
After=postgresql.service network.target

[Service]
Type=forking
User=postgres
Group=postgres
ExecStart=/usr/local/bin/patroni /etc/patroni/patroni.yml
KillMode=process
Restart=no

[Install]
WantedBy=multi-user.target
EOF

    # 启动 Patroni
    sudo systemctl daemon-reload
    sudo systemctl enable patroni
    sudo systemctl start patroni
    echo ">>> Patroni 部署完成"

else
    echo "错误：未知的节点类型 ${NODE_TYPE}"
    echo "使用方式：bash deploy_techtrade_ha.sh <etcd|pg-node> <node_name>"
    exit 1
fi

echo "========== ${NODE_NAME} 部署完成 =========="
<!-- src:kp-025-03 -->

# 部署示例（按顺序执行）
# 1. 先部署 etcd 节点（3个节点）
bash deploy_techtrade_ha.sh etcd etcd-node1  # 在 192.168.1.101 上执行
bash deploy_techtrade_ha.sh etcd etcd-node2  # 在 192.168.1.102 上执行
bash deploy_techtrade_ha.sh etcd etcd-node3  # 在 192.168.1.103 上执行

# 2. 再部署 PostgreSQL + Patroni 节点（3个节点）
bash deploy_techtrade_ha.sh pg-node pg-node1  # 在 192.168.1.11 上执行
bash deploy_techtrade_ha.sh pg-node pg-node2  # 在 192.168.1.12 上执行
bash deploy_techtrade_ha.sh pg-node pg-node3  # 在 192.168.1.13 上执行