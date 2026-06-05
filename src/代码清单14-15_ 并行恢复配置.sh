# postgresql.conf 配置
wal_level = replica
max_wal_senders = 3
archive_mode = on
archive_command = 'test ! -f /var/lib/postgresql/backup/wal/%f && cp %p /var/lib/postgresql/backup/wal/%f'