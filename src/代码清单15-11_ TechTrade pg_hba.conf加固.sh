# 写入加固后的pg_hba.conf
cat > $PGDATA/pg_hba.conf << 'EOF'
# TechTrade 安全加固配置
# 原则：最小权限 + 强制SSL + IP白名单

# 本地管理连接
local   all         postgres                  peer

# 应用服务器连接（强制SSL）
hostssl  techtrade  app_user       127.0.0.1/32   scram-sha-256
hostssl  techtrade  app_readonly   127.0.0.1/32   scram-sha-256

# 复制连接（强制SSL）
hostssl  replication  replicator   127.0.0.1/32   scram-sha-256

# 拒绝所有非SSL连接
hostnossl  all  all  0.0.0.0/0     reject
EOF

# 创建应用用户（使用SCRAM认证）
psql << 'EOSQL'
-- 创建只读用户
CREATE ROLE app_readonly LOGIN PASSWORD 'TechTrade_ReadOnly_2026!';
GRANT CONNECT ON DATABASE techtrade TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

-- 创建读写用户
CREATE ROLE app_user LOGIN PASSWORD 'TechTrade_ReadWrite_2026!';
GRANT CONNECT ON DATABASE techtrade TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
EOSQL

# reload使pg_hba.conf生效
pg_ctl reload -D $PGDATA