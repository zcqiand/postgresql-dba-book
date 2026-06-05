-- 假设 orders 表有 100 行，order_id 从 1 到 100

-- 事务1：更新 order_id = 50 的行
UPDATE orders SET status = 'shipped' WHERE order_id = 50;

-- 事务2：插入一行新数据 order_id = 51
INSERT INTO orders (order_id, status) VALUES (101, 'pending');

-- PostgreSQL：事务2 成功（PG 没有 gap lock，不锁间隙）
-- MySQL InnoDB：在 Repeatable Read 下，事务2 可能被阻塞
--   （next-key lock 锁住了 order_id=50 及其前方间隙，
--    插入 order_id=101 如果在间隙范围内则被阻塞）