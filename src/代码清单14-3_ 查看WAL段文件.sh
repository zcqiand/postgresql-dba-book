# 使用 gzip 压缩 WAL 归档
archive_command = 'gzip < %p > /var/lib/postgresql/backup/wal/%f.gz'

# 恢复时需要解压缩
restore_command = 'gunzip < /var/lib/postgresql/backup/wal/%f.gz > %p'