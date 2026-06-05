
-- 改写 1：避免 SELECT *，只查询需要的列
-- 原始（低效）
SELECT * FROM orders WHERE user_id = 1;

-- 优化后
SELECT order_id, order_no, created_at, total_amount 
FROM orders WHERE user_id = 1;

-- 改写 2：使用 EXISTS 替代 IN（子查询效率）
-- 原始（低效）
SELECT * FROM products 
WHERE product_id IN (SELECT product_id FROM order_items WHERE quantity > 10);

-- 优化后（利用索引）
SELECT p.* FROM products p
WHERE EXISTS (
    SELECT 1 FROM order_items oi 
    WHERE oi.product_id = p.product_id AND oi.quantity > 10
);

-- 改写 3：批量操作替代循环
-- 原始（低效 - 循环更新）
-- DO $$ 
-- DECLARE
--   cur CURSOR FOR SELECT product_id FROM products WHERE stock < 10;
-- BEGIN
--   FOR rec IN cur LOOP
--     UPDATE products SET stock = 0 WHERE product_id = rec.product_id;
--   END LOOP;
-- END $$;

-- 优化后（批量更新）
UPDATE products SET stock = 0 WHERE stock < 10;