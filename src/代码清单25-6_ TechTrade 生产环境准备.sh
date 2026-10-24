# ========== TechTrade 生产环境准备 ==========
# 节点规划：
#   etcd 节点：192.168.1.101 (etcd-node1), 192.168.1.102 (etcd-node2), 192.168.1.103 (etcd-node3)
#   PostgreSQL+Patroni 节点：192.168.1.11 (pg-node1), 192.168.1.12 (pg-node2), 192.168.1.13 (pg-node3)
#   VIP（虚拟IP，用于漂移）：192.168.1.200

# 在所有节点上安装基础依赖
sudo apt-get update && sudo apt-get install -y \
    curl \
    wget \
    ca-certificates \
    gnupg \
    lsb-release \
    jq \
    vim

# 安装 PostgreSQL 18.4（在所有 pg-node 上）
curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo gpg --dearmor -o /usr/share/keyrings/postgresql-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/postgresql-keyring.gpg] http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" | sudo tee /etc/apt/sources.list.d/pgdg.list
sudo apt-get update
sudo apt-get install -y postgresql-18

# 验证 PostgreSQL 18.4 版本
psql --version
# psql (PostgreSQL) 18.4

# 创建 postgres 用户并配置 sudo 权限（用于 Patroni 管理）
sudo useradd -m -s /bin/bash postgres
sudo usermod -aG sudo postgres
sudo mkdir -p /var/lib/postgresql
sudo chown -R postgres:postgres /var/lib/postgresql

# 安装 Patroni 和 etcd 客户端（在所有节点上）
sudo pip3 install patroni[etcd]==4.5.4 psycopg2-binary

# 验证 Patroni 版本
patroni --version
# patroni 4.5.4

# 配置防火墙（开放必要端口）
# etcd: 2379, 2380
# PostgreSQL: 5432
# Patroni REST API: 8008
# VIP: 无需额外配置（通过 keepalived 或 etcd 维护）

# 在所有 etcd 节点开放端口
sudo ufw allow 2379/tcp
sudo ufw allow 2380/tcp

# 在所有 pg-node 开放端口
sudo ufw allow 5432/tcp
sudo ufw allow 8008/tcp
<!-- src:kp-025-01 -->