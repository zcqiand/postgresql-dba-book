-- 模拟：两个会话同时扣减不同商品，然后交叉扣减

-- 会话1：扣减商品1的库存
BEGIN;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;

-- 会话2：扣减商品2的库存
-- 先插入商品2
INSERT INTO inventory VALUES (2, 50);
BEGIN;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 2;

-- 会话1：尝试扣减商品2（等待会话2）
UPDATE inventory SET stock = stock - 1 WHERE product_id = 2;

-- 会话2：尝试扣减商品1（触发死锁！）
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;
-- ERROR: deadlock detected
-- DETAIL: Process 12345 waits for ShareLock on transaction 67890...