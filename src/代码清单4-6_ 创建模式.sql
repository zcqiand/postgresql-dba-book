-- 创建模式
CREATE SCHEMA orders;

-- 创建模式并指定所有者
CREATE SCHEMA inventory AUTHORIZATION db_user;

-- 在特定模式下创建对象
CREATE TABLE orders.order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);