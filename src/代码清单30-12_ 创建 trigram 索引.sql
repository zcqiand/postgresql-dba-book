-- 在 products.name 列上创建 trigram 索引
CREATE INDEX idx_products_name_trgm
ON products USING gin (name gin_trgm_ops);

-- 测试模糊搜索效果
EXPLAIN ANALYZE
SELECT product_id, name, price
FROM products
WHERE name % '智能手机'
ORDER BY similarity(name, '智能手机') DESC
LIMIT 10;