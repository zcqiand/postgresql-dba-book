
-- 更新表统计信息（ ANALYZE ）
ANALYZE orders;
ANALYZE users;
ANALYZE products;

-- 查看统计信息陈旧的表
SELECT 
    schemaname,
    tablename,
    n_live_tup,
    n_dead_tup,
    last_analyze,
    last_autoanalyze
FROM pg_stat_user_tables
WHERE n_dead_tup > 10000
ORDER BY n_dead_tup DESC;

-- 设置自动统计信息收集
ALTER TABLE orders SET STATISTICS target = 500;
ALTER TABLE users SET STATISTICS target = 500;