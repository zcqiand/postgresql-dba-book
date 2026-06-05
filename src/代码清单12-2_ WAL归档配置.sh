archive_mode = on
archive_command = 'test -f /mnt/storage/archived_wal/%f && cp %p /mnt/storage/archived_wal/%f'
archive_timeout = 300
wal_level = replica
max_wal_senders = 3
wal_keep_size = 256MB