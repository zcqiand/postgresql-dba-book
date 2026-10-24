-- MySQL语法
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM users;

-- PostgreSQL语法（使用 || 操作符）
SELECT first_name || ' ' || last_name AS full_name
FROM users;

-- PostgreSQL语法（使用CONCAT函数，PG 10+支持）
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM users;