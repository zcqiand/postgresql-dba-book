#!/bin/bash
# TechTrade 流复制搭建脚本
# 环境：主节点 192.168.1.10，备节点 192.168.1.11
# PostgreSQL 18.4 / Ubuntu 24.04 LTS

set -e

echo "=== TechTrade 流复制搭建 ==="

# === 主节点操作（192.168.1.10）===

echo "[主节点] 配置流复制参数..."
sudo -u postgres psql <<EOF
ALTER SYSTEM SET wal_level = replica;
ALTER SYSTEM SET max_wal_senders = 10;
ALTER SYSTEM SET wal_keep_size = '512MB';
ALTER SYSTEM SET hot_standby = on;
ALTER SYSTEM SET listen_addresses = '*';
SELECT pg_reload_conf();
EOF

echo "[主节点] 创建复制用户..."
sudo -u postgres psql -c "CREATE ROLE replicator WITH REPLICATION LOGIN PASSWORD 'TechTrade_Replication_2026';"

echo "[主节点] 配置 pg_hba.conf..."
# 在 pg_hba.conf 中添加复制权限（注意放在已有规则之后）
echo "host    replication     replicator      192.168.1.0/24          scram-sha-256" | \
    sudo tee -a /etc/postgresql/18/main/pg_hba.conf

sudo systemctl reload postgresql

# === 备节点操作（192.168.1.11）===
echo "[备节点] 停止服务并清空数据目录..."
sudo systemctl stop postgresql
sudo rm -rf /var/lib/postgresql/18/main/*

echo "[备节点] 使用 pg_basebackup 拉取基础备份..."
sudo -u postgres pg_basebackup \
    -h 192.168.1.10 \
    -U replicator \
    -D /var/lib/postgresql/18/main \
    -Fp -Xs -P -R

echo "[备节点] 启动备节点..."
sudo systemctl start postgresql

echo "[验证] 检查复制状态..."
sudo -u postgres psql -h 192.168.1.10 -c "
SELECT application_name, client_addr, state, sync_state,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes
FROM pg_stat_replication;
"

echo "=== 搭建完成 ==="