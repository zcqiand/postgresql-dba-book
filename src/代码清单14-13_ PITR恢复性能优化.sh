# 查看当前 WAL 段文件
ls -la $PGDATA/pg_wal/

# WAL 段文件示例
-rw------- 1 postgres postgres 67108864 Jun  4 10:23 000000010000000000000001
-rw------- 1 postgres postgres 67108864 Jun  4 10:24 000000010000000000000002