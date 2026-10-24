-- 准备测试数据：商品 ID=1 的库存为 100
CREATE TABLE IF NOT EXISTS inventory (
    product_id INT PRIMARY KEY,
    stock INT NOT NULL DEFAULT 0
);
INSERT INTO inventory VALUES (1, 100);

-- 会话1：开启事务，扣减库存但不提交
BEGIN;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;
-- 锁住了 product_id=1 这一行

-- 会话2：同时尝试扣减同一商品（会被阻塞）
BEGIN;
UPDATE inventory SET stock = stock - 1 WHERE product_id = 1;
-- 此时会话2 等待会话1 提交或回滚

-- 在第三个会话中查看锁等待
SELECT blocked.pid AS 被阻塞进程,
       blocked.query AS 被阻塞查询,
       now() - blocked.query_start AS 等待时长,
       blocker.pid AS 阻塞源,
       blocker.query AS 阻塞源查询
FROM pg_stat_activity blocked
JOIN LATERAL pg_blocking_pids(blocked.pid) AS bp(pid) ON true
JOIN pg_stat_activity blocker ON blocker.pid = bp.pid;