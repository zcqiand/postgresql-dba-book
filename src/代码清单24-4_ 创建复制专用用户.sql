-- 在主节点执行
CREATE ROLE replicator WITH REPLICATION LOGIN PASSWORD 'your_secure_password';
-- 注意：REPLICATION 权限是流复制必需的
-- 生产环境中密码应使用强密码，并通过 scram-sha-256 认证