# 在备节点服务器上执行
# 1. 先停止备节点的 PostgreSQL 服务
sudo systemctl stop postgresql

# 2. 清空备节点的数据目录
sudo rm -rf /var/lib/postgresql/18/main/*

# 3. 使用 pg_basebackup 从主节点拉取基础备份
sudo -u postgres pg_basebackup \
    -h 192.168.1.10 \          # 主节点 IP
    -U replicator \            # 复制用户
    -D /var/lib/postgresql/18/main \  # 备节点数据目录
    -Fp \                      # plain 格式（直接拷贝文件）
    -Xs \                      # 流式传输 WAL（备份期间同步需要的 WAL）
    -P \                       # 显示进度
    -R                         # 自动创建 standby.signal 和配置连接信息
    # -R 参数（PG 12+）会自动：
    #   1. 创建 standby.signal 文件（标记此节点为备节点）
    #   2. 在 postgresql.auto.conf 中写入 primary_conninfo