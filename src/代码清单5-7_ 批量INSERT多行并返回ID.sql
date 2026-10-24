INSERT INTO products (product_name, price, stock_count)
VALUES
    ('Keyboard', 199.00, 50),
    ('Monitor', 1299.00, 30),
    ('USB Hub', 59.00, 200)
RETURNING product_id, product_name;