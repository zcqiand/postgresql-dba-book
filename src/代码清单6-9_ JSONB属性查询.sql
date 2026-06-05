-- 查询手机，获取处理器和运行内存
SELECT
    product_id,
    product_name,
    extra_attributes->>'processor' AS processor,
    extra_attributes->>'ram' AS ram
FROM techtrade.products
WHERE category_id = 1 AND status = 'active';

-- 查询支持5G且价格低于5000元的手机
SELECT product_id, product_name, price
FROM techtrade.products
WHERE extra_attributes @> '{"features": ["5G"]}'
  AND price < 5000;