-- 查看参数的上下文信息
SELECT name, setting, unit, context, vartype, boot_val
FROM pg_settings
WHERE name IN ('shared_buffers', 'work_mem', 'max_connections')
ORDER BY name;