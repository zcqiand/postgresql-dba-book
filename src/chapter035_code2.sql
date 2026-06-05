-- 悲观锁：先锁定，再操作
BEGIN;
SELECT stock FROM products WHERE product_id = 1 FOR UPDATE;
-- 锁定 product_id = 1 的行，直到事务提交/回滚

-- 此时其他事务尝试获取同一行的锁会被阻塞
UPDATE products SET stock = stock - 1 WHERE product_id = 1;
COMMIT;