# 如果是 WAL 过多，可以手动归档并删除
psql -U postgres -c "SELECT pg_switch_wal();"

# 检查 archive_mode 是否启用
psql -U postgres -c "SHOW archive_mode;"

# 如果启用了归档，可以清理已归档的 WAL
# 如果没有启用归档，可以临时设置 wal_level = minimal 然后重启