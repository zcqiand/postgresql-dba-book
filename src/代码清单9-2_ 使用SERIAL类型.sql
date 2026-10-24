-- PostgreSQL等价结构
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,  -- SERIAL自动创建序列和NOT NULL约束
    order_no VARCHAR(32) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);