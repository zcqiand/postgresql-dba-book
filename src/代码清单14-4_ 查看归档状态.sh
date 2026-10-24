# postgresql.conf 中设置
checkpoint_timeout = 15min      # 默认 5min，可适当增大
max_wal_size = 2GB              # 默认 1GB，影响检查点频率