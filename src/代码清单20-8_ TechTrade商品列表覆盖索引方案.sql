-- 场景3：按分类查询商品列表（高频查询，只返回三列）
SELECT name, price, sales_count
FROM products
WHERE category_id = 10 AND status = 'active'
ORDER BY sales_count DESC
LIMIT 20;

-- 创建覆盖索引（排序列 + 过滤列 + 返回列全部包含在索引中）
CREATE INDEX CONCURRENTLY idx_products_category_active_covering
    ON products(category_id, sales_count DESC)
    INCLUDE (name, price)
    WHERE status = 'active';

-- 验证：Index-Only Scan（无回表）
EXPLAIN ANALYZE
SELECT name, price, sales_count
FROM products
WHERE category_id = 10 AND status = 'active'
ORDER BY sales_count DESC
LIMIT 20;
-- 预期：Index Only Scan using idx_products_category_active_covering