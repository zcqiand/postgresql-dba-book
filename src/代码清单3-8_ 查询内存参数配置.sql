-- 综合查询关键内存参数并格式化输出（MB为单位）
SELECT
    name,
    CASE
        WHEN unit = '8kB' THEN (setting::bigint * 8 / 1024)::text || ' MB'
        WHEN unit = 'kB' THEN (setting::bigint / 1024)::text || ' MB'
        WHEN unit = 'MB' THEN setting || ' MB'
        WHEN unit = 'GB' THEN setting || ' GB'
        ELSE setting
    END AS value,
    short_desc
FROM pg_settings
WHERE name IN (
    'shared_buffers',
    'work_mem',
    'maintenance_work_mem',
    'effective_cache_size',
    'wal_buffers'
)
ORDER BY name;