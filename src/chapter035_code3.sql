-- 乐观锁：通过版本号检测冲突
BEGIN;
SELECT stock, version FROM products WHERE product_id = 1;
-- 返回：stock = 1, version = 5

-- 执行更新时检查版本号
UPDATE products 
SET stock = stock - 1, version = version + 1 
WHERE product_id = 1 AND version = 5;
-- 影响行数：1（成功）

-- 其他事务的更新会失败（version 已变为 6）
COMMIT;