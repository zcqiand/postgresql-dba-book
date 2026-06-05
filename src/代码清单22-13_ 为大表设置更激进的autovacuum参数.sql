-- 对 orders 表设置更低的 autovacuum 阈值
-- 默认：变更 10% 行时触发；改为 5%
ALTER TABLE orders SET (
    autovacuum_analyze_scale_factor = 0.05,
    autovacuum_analyze_threshold = 10000
);

-- 查看确认
SELECT relname,
       reloptions
FROM pg_class
WHERE relname = 'orders';
-- 输出应包含：
-- {autovacuum_analyze_scale_factor=0.05,autovacuum_analyze_threshold=10000}