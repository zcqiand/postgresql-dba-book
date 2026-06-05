# 手动方式（了解原理用，推荐直接用 -R）

# 1. 创建 standby.signal 文件（告诉 PostgreSQL 这是备节点）
touch /var/lib/postgresql/18/main/standby.signal

# 2. 配置主节点连接信息（写入 postgresql.auto.conf）
cat >> /var/lib/postgresql/18/main/postgresql.auto.conf <<EOF
primary_conninfo = 'host=192.168.1.10 port=5432 user=replicator password=your_secure_password'
EOF