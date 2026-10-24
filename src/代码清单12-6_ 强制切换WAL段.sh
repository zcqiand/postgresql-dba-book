# 强制切换 WAL 段，触发归档
psql -c "SELECT pg_switch_wal();"

# 检查归档目录
ls -la /mnt/storage/archived_wal/