-- 找出每个分类下价格最高的商品
WITH ranked_products AS (
    SELECT
        p.product_id,
        p.product_sku,
        p.product_name,
        p.price,
        p.stock_quantity,
        c.category_name,
        RANK() OVER (PARTITION BY c.category_id ORDER BY p.price DESC) AS price_rank
    FROM products p
    INNER JOIN categories c ON p.category_id = c.category_id
    WHERE p.is_active = TRUE
)
SELECT
    category_name,
    product_sku,
    product_name,
    price,
    stock_quantity,
    price_rank
FROM ranked_products
WHERE price_rank = 1
ORDER BY category_name;