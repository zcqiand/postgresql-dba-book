-- 商品表结构（简化）
-- products(id, name, category_id, price, status, attributes JSONB, sales_count)

-- 场景1：按 JSONB 属性搜索（颜色=红色，且内存=256GB）
SELECT product_id, name, price
FROM products
WHERE status = 'active'
  AND attributes @> '{"color": "红色", "memory": "256GB"}'::jsonb;

-- 创建 GIN 索引（使用 jsonb_path_ops，只支持 @> 操作符但更高效）
CREATE INDEX CONCURRENTLY idx_products_attrs_gin
    ON products USING gin (attributes jsonb_path_ops);

-- 验证索引效果
EXPLAIN ANALYZE
SELECT product_id, name, price
FROM products
WHERE status = 'active'
  AND attributes @> '{"color": "红色", "memory": "256GB"}'::jsonb;
-- 预期：Bitmap Heap Scan + Bitmap Index Scan using idx_products_attrs_gin