# 在第一个终端启动 psql 连接
psql -U postgres -d postgres

# 在第二个终端再启动一个 psql 连接（模拟多客户端场景）
psql -U postgres -d postgres