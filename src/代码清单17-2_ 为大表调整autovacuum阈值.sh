# 针对大表设置更激进的清理策略
# 场景：orders表有1000万行，默认需要200万死元组才触发
# 调整为0.01（即10万死元组就触发）
sudo -u postgres psql << 'EOF'
-- 对单个大表设置更小的 scale_factor
ALTER TABLE orders SET (
    autovacuum_vacuum_scale_factor = 0.01,
    autovacuum_analyze_scale_factor = 0.01
);

-- 或直接用阈值控制（适合行数波动大的表）
ALTER TABLE orders SET (
    autovacuum_vacuum_scale_factor = 0,
    autovacuum_vacuum_threshold = 50000
);

-- 验证设置
SELECT relname, reloptions
FROM pg_class
WHERE relname = 'orders';
EOF