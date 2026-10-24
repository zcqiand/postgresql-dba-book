WITH active_products AS (
    SELECT product_id, product_name, price, category_id
    FROM products
    WHERE status = 'active'
),
category_totals AS (
    SELECT category_id, SUM(price) as total_value
    FROM active_products
    GROUP BY category_id
)
SELECT
    c.category_name,
    ct.total_value,
    COUNT(ap.product_id) as product_count
FROM category_totals ct
JOIN categories c ON c.id = ct.category_id
JOIN active_products ap ON ap.category_id = ct.category_id
GROUP BY c.category_name, ct.total_value
ORDER BY ct.total_value DESC;