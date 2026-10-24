-- MySQL默认行为（不区分大小写）
SELECT * FROM users WHERE username = 'Admin';

-- PostgreSQL默认行为（区分大小写）
SELECT * FROM users WHERE username = 'Admin';
-- 需要区分大小写

-- 如果需要不区分大小写，使用 ILIKE 或 LOWER
SELECT * FROM users WHERE LOWER(username) = LOWER('Admin');
SELECT * FROM users WHERE username ILIKE 'Admin';