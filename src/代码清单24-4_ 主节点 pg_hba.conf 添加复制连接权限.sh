# 在 pg_hba.conf 末尾添加（在现有规则之前）
# TYPE  DATABASE        USER            ADDRESS                 METHOD
host    replication     replicator      192.168.1.0/24          scram-sha-256
# 说明：
# - replication 是特殊的数据库名，表示复制连接
# - replicator 是专门创建的复制用户
# - 限制 IP 段，提高安全性