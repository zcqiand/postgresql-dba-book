-- 查看当前所有内存相关参数
SHOW ALL;

-- 查看特定参数及其来源
SELECT name, setting, source, applied
FROM pg_settings
WHERE name IN ('shared_buffers', 'work_mem', 'maintenance_work_mem');