INSERT INTO products
    (product_sku, product_name, category_id, price, stock_quantity, is_active, seller_id)
VALUES
    ('SKU-ELEC-001', '华为 MateBook 14s', 1, 7499.00, 100, TRUE, 1001),
    ('SKU-ELEC-002', 'ThinkPad X1 Carbon', 1, 12999.00, 50, TRUE, 1001),
    ('SKU-ELEC-003', 'Apple iPhone 15 Pro', 2, 8999.00, 200, TRUE, 1002),
    ('SKU-ELEC-004', '小米 移动电源 20000mAh', 3, 129.00, 500, TRUE, 1003),
    ('SKU-ELEC-005', '罗技 MX Master 3S 鼠标', 3, 799.00, 150, TRUE, 1003)
RETURNING product_id, product_sku, product_name, price;