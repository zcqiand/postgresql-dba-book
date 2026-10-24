-- 场景：查询商品列表（按分类过滤，返回名称和价格）
-- 普通索引：Index Scan + 回表
CREATE INDEX idx_products_category ON products(category_id);

-- 覆盖索引：Index-Only Scan（无需回表）
CREATE INDEX idx_products_category_covering
    ON products(category_id) INCLUDE (name, price);

-- 验证：覆盖索引查询
EXPLAIN ANALYZE
SELECT category_id, name, price
FROM products
WHERE category_id = 5;
-- 预期输出：Index Only Scan using idx_products_category_covering