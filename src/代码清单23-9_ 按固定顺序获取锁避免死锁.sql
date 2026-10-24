-- 原则：所有事务按 product_id 升序获取锁

-- 修改后的扣减逻辑（在应用层保证顺序）
-- 场景：用户同时购买商品 3 和商品 1

-- 正确做法：先锁 product_id=1，再锁 product_id=3
BEGIN;
-- 按主键排序，先扣减 ID 较小的
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 3;
COMMIT;

-- 另一种方案：使用 SELECT FOR UPDATE 显式锁行
BEGIN;
-- 先按顺序锁定所有需要的行
SELECT * FROM inventory
WHERE product_id IN (1, 3)
ORDER BY product_id
FOR UPDATE;

-- 再执行扣减
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 3;
COMMIT;