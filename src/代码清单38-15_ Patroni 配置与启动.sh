# 创建配置目录
sudo mkdir -p /etc/patroni

# 创建 Patroni 配置（以 Node-1 为例）
cat | sudo tee /etc/patroni/patroni.yml > /dev/null <<'EOF'
scope: fintech-pg-cluster
namespace: /service
name: pg-<节点编号>

consul:
  host: 127.0.0.1:8500
  port: 8500
  scheme: http
  datacenter: pg-ha-dc
  service_check_interval: 10s
  register_service: true

postgresql:
  listen: 0.0.0.0:5432
  connect_address: <本节点IP>:5432
  data_dir: /var/lib/postgresql/18/main
  bin_dir: /usr/lib/postgresql/18/bin
  authentication:
    replication:
      username: repl_user
      password: <你的repl_user密码>
    superuser:
      username: postgres
      password: <你的postgres密码>
  create_replica_methods:
    - basebackup
  basebackup:
    checkpoint: fast
  pg_hba:
    - host all all 0.0.0.0/0 md5
    - host replication all 0.0.0.0/0 md5
  synchronous_commit: on
  max_connections: 100
  wal_level: replica
  hot_standby: on
  max_replication_slots: 10
  max_wal_senders: 10

ttl: 30
fencing:
  enabled: true

restapi:
  listen: 0.0.0.0:8008
  connect_address: <本节点IP>:8008
EOF