SELECT
    product_name,
    price,
    LAG(price, 1) OVER (ORDER BY created_at) as prev_price,
    price - LAG(price, 1) OVER (ORDER BY created_at) as price_change,
    LEAD(price, 1) OVER (ORDER BY created_at) as next_price
FROM products
WHERE status = 'active';