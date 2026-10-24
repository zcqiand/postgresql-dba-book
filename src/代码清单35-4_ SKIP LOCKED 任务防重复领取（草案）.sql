-- 教学草案：FOR UPDATE SKIP LOCKED 任务领取（非仓内迁移）。
-- 业务场景（M03.F03 数据录入）：两名检测员同时到队列领检测记录，
-- 假设表里有两行可领任务 'TR-demo-01'、'TR-demo-02'（占位 id，替换成你库里的真实主键）。
-- 语义代价先讲清：SKIP LOCKED 是「跳过而非等待」。
--   适合队列领取：各领各的行，互不阻塞、互不重复；
--   不适合状态守卫：守卫查询若跳过被锁行，等于对竞争中的那一行绕过了检查。
-- 会话A：领取一条任务
BEGIN;
SELECT id FROM test_records
 WHERE verdict IS NULL            -- 只领还没有结论的记录
 ORDER BY id
 LIMIT 1
 FOR UPDATE SKIP LOCKED;          -- 被别人锁住的行直接跳过，绝不等待
-- 领到后在本事务内完成录入、写结论，COMMIT 后行锁才释放
COMMIT;
-- 会话B：A 未提交时执行完全相同的语句
BEGIN;
SELECT id FROM test_records
 WHERE verdict IS NULL
 ORDER BY id
 LIMIT 1
 FOR UPDATE SKIP LOCKED;
-- 'TR-demo-01' 正被 A 锁住，B 跳过它领到 'TR-demo-02'：两条任务各归一人
COMMIT;