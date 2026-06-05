# 警告：etcd是单点故障源，生产环境必须部署3节点或5节点etcd集群
# 以下在所有 etcd 节点（node1/node2/node3）上执行

# 下载并安装 etcd 3.5.x（适配 Patroni 4.x）
ETCD_VER=v3.5.12
curl -L https://github.com/etcd-io/etcd/releases/download/${ETCD_VER}/etcd-${ETCD_VER}-linux-amd64.tar.gz -o /tmp/etcd-${ETCD_VER}-linux-amd64.tar.gz
tar xzf /tmp/etcd-${ETCD_VER}-linux-amd64.tar.gz -C /tmp
sudo cp /tmp/etcd-${ETCD_VER}-linux-amd64/etcd* /usr/local/bin/

# 创建 etcd 用户和数据目录
sudo useradd -m -s /bin/bash etcd
sudo mkdir -p /var/lib/etcd
sudo chown etcd:etcd /var/lib/etcd

# 在 node1（192.168.1.101）上创建 etcd 配置文件
sudo tee /etc/etcd/etcd.conf.yml > /dev/null << 'EOF'
# etcd 节点名称（每个节点不同）
name: 'etcd-node1'

# 数据目录
data-dir: '/var/lib/etcd'

# 监听地址
listen-peer-urls: 'http://192.168.1.101:2380'
listen-client-urls: 'http://192.168.1.101:2379,http://127.0.0.1:2379'

# 集群节点列表（三个 etcd 节点）
initial-cluster: 'etcd-node1=http://192.168.1.101:2380,etcd-node2=http://192.168.1.102:2380,etcd-node3=http://192.168.1.103:2380'

# 集群启动令牌（每个集群唯一）
initial-cluster-state: 'new'
initial-cluster-token: 'patroni-etcd-cluster-token'

# 客户端访问地址（客户端连接到此地址）
advertise-client-urls: 'http://192.168.1.101:2379'

# 选举超时（毫秒）- 调整以适应网络延迟
election-timeout: '1000'

# 心跳间隔（毫秒）
heartbeat-interval: '100'
EOF

# node2（192.168.1.102）配置：name 改为 'etcd-node2'，listen-peer-urls 改为 2380 端口对应 IP
# node3（192.168.1.103）配置：name 改为 'etcd-node3'，listen-peer-urls 改为 2380 端口对应 IP

# 创建 systemd 服务文件（在所有节点执行）
sudo tee /etc/systemd/system/etcd.service > /dev/null << 'EOF'
[Unit]
Description=etcd distributed key-value store
Documentation=https://github.com/etcd-io/etcd
After=network-online.target
Wants=network-online.target

[Service]
Type=notify
User=etcd
ExecStart=/usr/local/bin/etcd --config-file=/etc/etcd/etcd.conf.yml
Restart=always
RestartSec=10
LimitNOFILE=40000

[Install]
WantedBy=multi-user.target
EOF

# 启动 etcd 服务（所有节点）
sudo systemctl daemon-reload
sudo systemctl enable etcd
sudo systemctl start etcd

# 验证 etcd 集群健康状态（在任意节点执行）
etcdctl --endpoints=http://192.168.1.101:2379,http://192.168.1.102:2379,http://192.168.1.103:2379 endpoint health
# 期望输出：Cluster is healthy
<!-- src:kp-025-02 -->

# 查看集群成员列表
etcdctl --endpoints=http://192.168.1.101:2379 member list -w table
# Member 1234567890abcdef is healthy: received heartbeat with term 123
# Member 234567890abcdef1 is healthy: received heartbeat with term 123
# Member 34567890abcdef12 is healthy: received heartbeat with term 123
# Started at 2026-06-04 00:00:00.123456789 +0000 UTC, namespace prefix /
<!-- src:kp-025-02 -->