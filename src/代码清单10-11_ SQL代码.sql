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