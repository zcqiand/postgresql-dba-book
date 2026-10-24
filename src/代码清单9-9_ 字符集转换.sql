-- MySQL原表（utf8mb4字符集）
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    description TEXT CHARACTER SET utf8mb4
);

-- PostgreSQL等价结构
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),  -- 默认使用数据库编码
    description TEXT
);