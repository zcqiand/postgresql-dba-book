-- 会话1：开启事务，读取一行（不加速任何锁）
BEGIN;
SELECT * FROM orders WHERE order_id = 1001;
-- 此时 order_id=1001 这行没有任何锁

-- 会话2：同时更新同一行（不会被阻塞）
UPDATE orders SET status = 'shipped' WHERE order_id = 1001;
-- 更新成功，说明 SELECT 没有阻塞 UPDATE

-- 会话1：再次读取（看到旧版本，MVCC 快照隔离）
SELECT * FROM orders WHERE order_id = 1001;
-- status 仍然是旧值（会话2未提交，MVCC 快照看不到未提交的修改）

COMMIT;