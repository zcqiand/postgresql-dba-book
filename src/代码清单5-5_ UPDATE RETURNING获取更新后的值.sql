UPDATE products
SET stock_count = stock_count - 5,
    updated_at = NOW()
WHERE product_id = 42
RETURNING product_id, stock_count, updated_at;