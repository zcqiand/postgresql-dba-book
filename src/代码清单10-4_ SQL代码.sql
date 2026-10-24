-- 常用查询：查找所有需要重启的 postmaster 级参数
SELECT name, setting, boot_val
FROM pg_settings
WHERE context = 'postmaster'
ORDER BY name;

-- 查找所有内存相关参数
SELECT name, setting, unit, context
FROM pg_settings
WHERE name LIKE '%mem%'
ORDER BY name;

-- 查找所有可动态修改的参数（不含 postmaster/internal）
SELECT count(*) as dynamic_params
FROM pg_settings
WHERE context NOT IN ('postmaster', 'internal');