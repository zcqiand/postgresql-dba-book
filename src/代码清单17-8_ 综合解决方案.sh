sudo -u postgres psql -d techtrade << 'EOF'
-- 1. 调整orders表的autovacuum阈值（降低触发门槛）
ALTER TABLE orders SET (
    autovacuum_vacuum_scale_factor = 0.01,
    autovacuum_vacuum_threshold = 10000,
    autovacuum_analyze_scale_factor = 0.01
);

-- 2. 立即执行一次手动VACUUM（不阻塞读写）
VACUUM VERBOSE ANALYZE orders;

-- 3. 如果膨胀严重（>50%），在维护窗口使用 pg_repack
-- 注意：需要提前安装 pg_repack 扩展

-- 4. 验证效果
SELECT
    relname,
    pg_size_pretty(pg_relation_size(relname::regclass)) AS 当前大小,
    n_dead_tup AS 剩余死元组数
FROM pg_stat_user_tables
WHERE relname = 'orders';
EOF