-- MySQL语法（使用反引号）
SELECT `id`, `order_no`, `total_amount`
FROM `orders`
WHERE `status` = 'completed';

-- PostgreSQL语法（使用双引号）
SELECT id, order_no, total_amount
FROM orders
WHERE status = 'completed';