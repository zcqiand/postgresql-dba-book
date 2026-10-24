-- 查看需要重启的参数（context = 'postmaster'）
SELECT name, setting, boot_val
FROM pg_settings
WHERE context = 'postmaster'
ORDER BY name;