-- 查询 extra_attributes 包含 'features' 键的商品
SELECT product_id, product_name
FROM techtrade.products
WHERE extra_attributes ? 'features';

-- 查询 extra_attributes 包含 features 数组且包含 noise_cancellation 的商品
SELECT product_id, product_name
FROM techtrade.products
WHERE extra_attributes @> '{"features": ["noise_cancellation"]}';