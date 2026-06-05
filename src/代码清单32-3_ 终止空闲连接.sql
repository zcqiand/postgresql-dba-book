-- 方案1：终止空闲连接（紧急止血）
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE state = 'idle'
AND query_start < now() - interval '30 minutes';

-- 方案2：终止 idle in transaction 连接（这类更危险）
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE state = 'idle in transaction'
AND query_start < now() - interval '10 minutes';

-- 方案3：修改 max_connections（需要重启）
-- 临时方案：杀掉特定应用的全部连接
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE application_name = 'your_app_name';