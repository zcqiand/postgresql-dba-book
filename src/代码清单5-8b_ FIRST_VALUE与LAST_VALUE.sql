-- 查询每个分类中价格最高和最低的商品
SELECT
    product_name,
    category_id,
    price,
    FIRST_VALUE(product_name) OVER (
        PARTITION BY category_id ORDER BY price DESC
    ) AS cheapest_in_category,
    LAST_VALUE(product_name) OVER (
        PARTITION BY category_id ORDER BY price ASC
        RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS most_expensive_in_category
FROM products
WHERE is_active = TRUE;