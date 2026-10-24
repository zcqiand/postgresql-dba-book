# 在 pg_hba.conf 中添加复制连接权限
host replication all 127.0.0.1/32 scram-sha-256
host replication all ::1/128 scram-sha-256