# 紧急修复：在主节点添加复制槽
psql -U postgres -c "SELECT pg_create_physical_replication_slot('standby1_slot');"

# 或者增加 wal_keep_size
psql -U postgres -c "ALTER SYSTEM SET wal_keep_size = 2048;"

# 备节点重连
pg_ctl reload -D $PGDATA