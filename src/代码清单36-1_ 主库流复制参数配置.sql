-- 在 postgresql.conf 中设置：
wal_level = replica        -- 开启物理复制
max_wal_senders = 5        -- 最多5个复制连接
wal_keep_size = 1GB        -- 保留足够 WAL 以支持从库追平

-- 在 pg_hba.conf 中添加复制权限：
host  replication  replicator  192.168.1.0/24  scram-sha-256