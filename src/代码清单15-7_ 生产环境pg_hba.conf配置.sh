# =====================================================
# TechTrade 电商平台 生产环境 pg_hba.conf
# 原则：最小权限 + 强制SSL + IP白名单
# =====================================================

# 本地管理连接：使用peer认证（操作系统用户映射）
local   all         postgres                  peer
local   replication replicator                 peer

# 应用服务器连接：强制SSL + SCRAM认证
hostssl  techtrade  app_user       10.0.1.10/32   scram-sha-256
hostssl  techtrade  app_readonly   10.0.1.11/32   scram-sha-256

# 复制连接：强制SSL
hostssl  replication  replicator   10.0.2.0/24    scram-sha-256

# 监控系统连接：只读权限 + 限制IP
hostssl  techtrade  monitor_user   10.0.3.10/32   scram-sha-256

# 拒绝所有其他连接（显式拒绝规则）
hostnossl  all  all  0.0.0.0/0     reject
host       all  all  0.0.0.0/0     reject