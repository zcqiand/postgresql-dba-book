-- 使用 ALTER SYSTEM 修改参数（写入 postgresql.auto.conf）
ALTER SYSTEM SET shared_buffers = '8GB';

-- 验证修改
SHOW shared_buffers;           -- 当前会话的值
SELECT * FROM pg_settings WHERE name = 'shared_buffers';  -- 所有上下文信息