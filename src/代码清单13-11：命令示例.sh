# postgresql.conf 配置
wal_level = replica
max_wal_senders = 10
wal_keep_size = 1GB
archive_mode = on
archive_command = 'test ! -f /backup/archive/%%f && cp %%p /backup/archive/%%f'