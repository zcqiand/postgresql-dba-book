-- 使用 ALTER SYSTEM 修改参数（写入 postgresql.auto.conf）
ALTER SYSTEM SET shared_buffers = '8GB';

-- 验证修改
SHOW shared_buffers;           -- 当前会话的值
SELECT * FROM pg_settings WHERE name = 'shared_buffers';  -- 所有上下文信息


**第三层：会话级 SET 命令（临时覆盖）**

在当前会话中临时修改参数，只对当前连接生效，断开连接后恢复原值。常用于测试不同配置的效果。