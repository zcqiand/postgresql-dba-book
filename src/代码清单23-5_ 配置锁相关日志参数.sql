-- 确保锁等待被记录到日志
ALTER SYSTEM SET log_lock_waits = on;
-- 超过此时间的锁等待会被记录（默认 1 秒）
ALTER SYSTEM SET deadlock_timeout = '1s';
SELECT pg_reload_conf();