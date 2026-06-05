-- 场景：两个 Schema 都有 users 表
SET search_path TO orders, inventory;

SELECT * FROM users;
-- 实际引用的是 orders.users，因为 search_path 中 orders 在前

-- 如果想明确指定
SELECT * FROM inventory.users;