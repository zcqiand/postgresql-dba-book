-- 在 PostgreSQL 中验证配置
SELECT
    name,
    setting,
    unit,
    CASE
        WHEN name = 'shared_buffers' THEN '建议: ' || (current_setting('shared_buffers')::int8 / 1024 / 1024 / 1024) || 'GB'
        ELSE ''
    END as recommendation
FROM pg_settings
WHERE name IN ('shared_buffers', 'work_mem', 'maintenance_work_mem', 'effective_cache_size')
ORDER BY name;


### 10.4.3 实际配置演示：ALTER SYSTEM 动态调参

现在我们用 ALTER SYSTEM 在生产环境上动态调整参数。首先查看当前配置：