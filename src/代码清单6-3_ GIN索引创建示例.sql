-- 在 JSONB 列上创建 GIN 索引
CREATE INDEX idx_products_extra_attributes ON techtrade.products USING GIN (extra_attributes);

-- 创建表达式索引（针对特定路径）
CREATE INDEX idx_products_brand ON techtrade.products ((extra_attributes->>'brand'));

-- 使用 EXPLAIN 验证索引是否被使用
EXPLAIN SELECT product_id, product_name
FROM techtrade.products
WHERE extra_attributes @> '{"features": ["noise_cancellation"]}';