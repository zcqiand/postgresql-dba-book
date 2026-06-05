-- MySQL语法（ONLY_FULL_GROUP_BY关闭时可用）
SELECT status, COUNT(*), created_at
FROM orders
GROUP BY status;

-- PostgreSQL语法（严格要求）
SELECT status, COUNT(*), MAX(created_at)
FROM orders
GROUP BY status;