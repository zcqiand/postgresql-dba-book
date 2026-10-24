-- 连接1：开启一个大事务
BEGIN;
UPDATE samples SET status = 'registered' WHERE sample_id = 1001;
-- 不提交，保持事务开启

-- 连接2-5：创建多个 idle in transaction 连接
BEGIN;
SELECT * FROM users WHERE user_id = 1;
-- 不提交