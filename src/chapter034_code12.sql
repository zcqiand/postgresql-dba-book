-- 代码清单34-9: 性能验证查询

-- 验证1：JSONB 属性查询性能
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id, title
FROM products
WHERE category_id = 1
  AND sku_attrs @> '[{"color": "白色"}]'
  AND dynamic_attrs @> '{"customization": {"embroidery": true}}'
LIMIT 20;

-- 验证2：全文搜索性能
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id, title, ts_rank(search_vector, query) AS rank
FROM products, to_tsquery('zhcfg', '商品 & 测试') query
WHERE search_vector @@ query
  AND category_id = 1
ORDER BY rank DESC
LIMIT 20;

-- 验证3：复合条件查询（分类+属性+排序）
EXPLAIN (ANALYZE, BUFFERS)
SELECT product_id, title, price, created_at
FROM products
WHERE category_id = 1
  AND status = 1
  AND price BETWEEN 100 AND 500
  AND dynamic_attrs -> 'tags' ? '热卖'
ORDER BY created_at DESC
LIMIT 40;

-- 验证4：SKU 库存查询
EXPLAIN (ANALYZE)
SELECT 
    product_id,
    jsonb_array_elements(sku_attrs) ->> 'sku_id' AS sku_id,
    (jsonb_array_elements(sku_attrs) ->> 'stock')::INTEGER AS stock
FROM products
WHERE category_id = 1
  AND (jsonb_array_elements(sku_attrs) ->> 'stock')::INTEGER < 100;

-- 验证5：分区裁剪效果
EXPLAIN (ANALYZE)
SELECT * FROM products
WHERE category_id = 2
  AND created_at >= CURRENT_DATE - INTERVAL '30 days';

-- 性能基准测试
\timing on
-- 第一次查询（冷数据）
SELECT COUNT(*) FROM products WHERE category_id = 1 AND sku_attrs @> '[{"color": "白色"}]';
-- 第二次查询（热数据）
SELECT COUNT(*) FROM products WHERE category_id = 1 AND sku_attrs @> '[{"color": "白色"}]';
\timing off

-- 查看统计信息
SELECT 
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch,
    pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
WHERE relname = 'products';