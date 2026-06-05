-- 代码清单34-10: 优化脚本

-- 1. 添加覆盖索引
CREATE INDEX idx_products_cover_v2 ON products (category_id, status) 
    INCLUDE (product_id, title, price, created_at);

-- 2. 添加 JSONB 路径索引
CREATE INDEX idx_products_sku_color ON products USING GIN (
    (sku_attrs -> '$.[*].color' jsonb_path_ops)
);

-- 3. 定期分析脚本（建议每日执行）
UPDATE pg_statistic
SET stanullfrac = 0.01
WHERE starelid = 'products'::regclass;

ANALYZE products;

-- 4. 查看慢查询日志
SELECT 
    query,
    calls,
    mean_time,
    total_time,
    rows
FROM pg_stat_statements
WHERE query LIKE '%products%'
ORDER BY mean_time DESC
LIMIT 10;

COMMENT ON TABLE products IS 'TechTrade商品表：分区存储+JSONB属性+全文搜索';