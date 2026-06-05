-- 假设这是MySQL中的techtrade数据库

CREATE DATABASE IF NOT EXISTS techtrade_mysql
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE techtrade_mysql;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    status TINYINT DEFAULT 1 COMMENT '1:active, 0:inactive'
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_no VARCHAR(32) NOT NULL UNIQUE,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 插入模拟数据
INSERT INTO users (username, email, password_hash, status) VALUES
    ('alice', 'alice@example.com', '$2b$10$examplehash1', 1),
    ('bob', 'bob@example.com', '$2b$10$examplehash2', 1),
    ('charlie', 'charlie@example.com', '$2b$10$examplehash3', 0);

INSERT INTO products (name, description, price, stock, category_id) VALUES
    ('PostgreSQL实战指南', '从零开始掌握PG数据库', 89.00, 100, 1),
    ('MySQL性能优化', '深入理解MySQL内核', 78.50, 50, 1),
    ('数据库设计艺术', '范式与反范式的博弈', 65.00, 30, 1);

INSERT INTO orders (user_id, order_no, total_amount, status) VALUES
    (1, 'ORD20240604001', 89.00, 'completed'),
    (1, 'ORD20240604002', 143.50, 'completed'),
    (2, 'ORD20240604003', 65.00, 'pending');