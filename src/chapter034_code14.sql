-- 验收查询
-- 1. 确认分区存在
SELECT COUNT(*) FROM products;  -- 应返回 10000
SELECT COUNT(*) FROM products_clothing;  -- 应返回约 2500

-- 2. 确认 JSONB 查询使用索引
EXPLAIN (FORMAT TEXT) 
SELECT * FROM products WHERE sku_attrs @> '[{"color": "白色"}]';
-- 应包含 "Index Scan using idx_products_sku_attrs"

-- 3. 确认全文搜索工作
SELECT title FROM products WHERE search_vector @@ to_tsquery('zhcfg', '商品');
-- 应返回包含"商品"的标题

-- 4. 确认分区裁剪
EXPLAIN (FORMAT TEXT)
SELECT * FROM products WHERE category_id = 1;
-- 应包含 "Partition filter"