-- 教学草案：SELECT FOR UPDATE 悲观锁守卫（非仓内迁移）。
-- id 请替换成你库里真实的接样单主键。
BEGIN;
-- SET LOCAL 只影响本事务：把「无限等锁」变成「限时失败」，便于双会话演练观察
SET LOCAL lock_timeout = '3s';
-- FOR UPDATE 的行锁一经取得，持有到 COMMIT/ROLLBACK 才释放；
-- 期间其他会话对同一行的 FOR UPDATE / UPDATE / DELETE 全部阻塞等待
SELECT flow_status FROM sample_receipts WHERE id = 'R-flow-demo-01' FOR UPDATE;
 flow_status
-------------
 receiving
(1 row)
-- 会话B 此时执行同样两条语句，等锁 3 秒后失败：
--   ERROR:  canceling statement due to lock timeout
-- 锁住期间放心推进并提交：
UPDATE sample_receipts
   SET flow_status = 'task_assignment', updated_at = now()
 WHERE id = 'R-flow-demo-01';
COMMIT;
-- 多行加锁务必按固定顺序（例如 ORDER BY id）逐行取得，
-- 两个事务交叉锁多行会互相等待形成死锁（第 23 章已演练）