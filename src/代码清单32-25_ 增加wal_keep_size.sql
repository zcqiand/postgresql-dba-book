-- 增加 wal_keep_size
ALTER SYSTEM SET wal_keep_size = 2048;
SELECT pg_reload_conf();