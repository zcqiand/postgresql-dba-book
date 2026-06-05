-- 验收查询

-- 1. 确认订单表存在
SELECT COUNT(*) FROM orders;  -- 应返回 10

-- 2. 确认库存不超卖
SELECT stock FROM products WHERE product_id = 1;  -- 应 >= 0

-- 3. 确认悲观锁和乐观锁都工作
SELECT create_order_pessimistic(999, 1, 'SKU-TEST', 1);  -- 应返回 order_id
SELECT create_order_optimistic(998, 2, 'SKU-TEST', 1);  -- 应返回 order_id

-- 4. 确认悲观锁阻止并发修改
-- 会话A：开始事务并锁定
BEGIN;
SELECT create_order_pessimistic(1, 1, NULL, 1);
-- 会话B：尝试相同操作会被阻塞（需要等待会话A提交）

-- 5. 确认乐观锁检测并发冲突
UPDATE products SET stock = 10, version = 1 WHERE product_id = 1;
-- 两个会话同时调用 create_order_optimistic，一个成功一个失败（并发冲突）