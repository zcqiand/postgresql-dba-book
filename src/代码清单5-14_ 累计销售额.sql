-- 计算每个商品在全局销售额中的累计占比
SELECT
    product_name,
    price,
    SUM(price) OVER (ORDER BY product_id) AS running_total,
    ROUND(
        100.0 * SUM(price) OVER (ORDER BY product_id) /
        SUM(price) OVER (),
        2
    ) AS percentage_of_total
FROM products
WHERE is_active = TRUE
ORDER BY product_id;