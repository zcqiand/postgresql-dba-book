CREATE TABLE products_serial (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);
-- 等价于：
-- CREATE SEQUENCE products_serial_product_id_seq;
-- CREATE TABLE products_serial (
--     product_id INTEGER DEFAULT nextval('products_serial_product_id_seq'),
--     ...
-- );