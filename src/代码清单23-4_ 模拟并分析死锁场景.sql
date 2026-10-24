-- 会话1：锁定订单 1001
BEGIN;
UPDATE orders SET status = 'processing' WHERE order_id = 1001;

-- 会话2：锁定订单 1002
BEGIN;
UPDATE orders SET status = 'processing' WHERE order_id = 1002;

-- 会话1：尝试锁定订单 1002（被会话2阻塞，开始等待）
UPDATE orders SET status = 'processing' WHERE order_id = 1002;
-- 此时会话1 阻塞等待...

-- 会话2：尝试锁定订单 1001（检测到死锁！）
UPDATE orders SET status = 'processing' WHERE order_id = 1001;
-- 会话2 报错：
-- ERROR: deadlock detected
-- DETAIL: Process 12345 waits for ShareLock on transaction 67890;
--         blocked by process 67890.