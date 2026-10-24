-- 练习第三步（示意）：对 35-8 的竞态做两种修复，各自验证一遍。
-- 每次验证前先复位：
-- UPDATE flow_demo SET result = NULL, flow_status = 'receiving' WHERE id = 'R-ex-01';
-- 修复一：条件更新（compare-and-set），两会话同抢一个状态列，胜负用受影响行数判定
-- 会话A：
BEGIN;
UPDATE flow_demo SET flow_status = 'task_assignment', updated_at = now()
 WHERE id = 'R-ex-01' AND flow_status = 'receiving';   -- UPDATE 1，A 赢，状态由 A 推进
COMMIT;
-- 会话B（几乎同时）：
BEGIN;
UPDATE flow_demo SET flow_status = 'task_assignment', updated_at = now()
 WHERE id = 'R-ex-01' AND flow_status = 'receiving';   -- 等 A 提交后重查 WHERE → UPDATE 0，B 输
ROLLBACK;
-- B 不是靠「等锁后重读」发现冲突，而是行数直接判负：0 就是输
-- 修复二：FOR UPDATE 悲观锁，胜负由「等锁后重读到的值」决定，不是行数
-- 会话A：
BEGIN;
SELECT result FROM flow_demo WHERE id = 'R-ex-01' FOR UPDATE;  -- 锁行，读到复位后的空值
UPDATE flow_demo SET result = 'A-改' WHERE id = 'R-ex-01';
COMMIT;
-- 会话B（几乎同时）：
BEGIN;
SELECT result FROM flow_demo WHERE id = 'R-ex-01' FOR UPDATE;  -- 阻塞等 A 的行锁
-- A COMMIT 后 B 的 SELECT 才返回，且读到的是已提交新值 'A-改'（不是会话开始时的空值）；
-- B 据此重判：result 已有人写过 → 放弃本次更新（或走业务冲突处理），而不是盲目再写
COMMIT;