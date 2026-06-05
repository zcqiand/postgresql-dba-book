DELETE FROM products
WHERE status = 'discontinued' AND deleted_at < NOW() - INTERVAL '1 year'
RETURNING product_id, product_name;