-- 演示 READ COMMITTED 下的更新丢失问题

-- 开启两个会话（会话A和会话B）

-- 会话A：读取库存
BEGIN;
SELECT stock FROM products WHERE product_id = 1;
-- 返回：stock = 1

-- 会话B：（在会话A提交前）读取库存
BEGIN;
SELECT stock FROM products WHERE product_id = 1;
-- 返回：stock = 1（同样的值）

-- 会话A：扣减库存
UPDATE products SET stock = stock - 1 WHERE product_id = 1;
-- 影响行数：1，库存变为 0

COMMIT;

-- 会话B：扣减库存
UPDATE products SET stock = stock - 1 WHERE product_id = 1;
-- 影响行数：1，库存变为 -1（超卖！）
-- 警告：READ COMMITTED 下，会话B看到的是会话A提交后的数据

COMMIT;