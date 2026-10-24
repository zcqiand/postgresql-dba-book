SELECT
    product_name,
    category_id,
    price,
    ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY price DESC) as row_num,
    RANK() OVER (PARTITION BY category_id ORDER BY price DESC) as rank,
    DENSE_RANK() OVER (PARTITION BY category_id ORDER BY price DESC) as dense_rank
FROM products
WHERE status = 'active';