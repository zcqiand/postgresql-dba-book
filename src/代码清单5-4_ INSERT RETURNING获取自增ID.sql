INSERT INTO products (product_name, price, stock_count)
VALUES ('Wireless Mouse', 89.50, 100)
RETURNING product_id, product_name, created_at;