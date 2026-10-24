-- 使用 ALTER SYSTEM 设置参数（写入 postgresql.auto.conf）
ALTER SYSTEM SET shared_buffers = '6GB';
ALTER SYSTEM SET maintenance_work_mem = '1GB';
ALTER SYSTEM SET effective_cache_size = '24GB';
ALTER SYSTEM SET work_mem = '128MB';
ALTER SYSTEM SET max_connections = '200';

-- 重载配置（使 ALTER SYSTEM 的修改生效）
-- 需要 superuser 权限
SELECT pg_reload_conf();

-- 验证修改结果
SHOW shared_buffers;  -- 应该是 6GB
SHOW work_mem;        -- 应该是 128MB