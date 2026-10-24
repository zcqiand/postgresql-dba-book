-- 配置 WAL 自动清理
ALTER SYSTEM SET wal_keep_size = 1024;  -- 保留至少 1GB WAL

-- 启用自动 vacuum
ALTER SYSTEM SET autovacuum = on;

-- 设置检查点间隔
ALTER SYSTEM SET checkpoint_timeout = '15min';
ALTER SYSTEM SET max_wal_size = '2GB';