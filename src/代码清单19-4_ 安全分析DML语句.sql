-- 安全分析 UPDATE 语句：用事务包裹并回滚
BEGIN;
EXPLAIN ANALYZE
UPDATE orders SET status = 'delivered' WHERE status = 'shipped';
ROLLBACK;  -- 回滚事务，不影响数据

-- 安全分析 DELETE 语句
BEGIN;
EXPLAIN ANALYZE
DELETE FROM user_sessions WHERE last_active < '2025-01-01';
ROLLBACK;