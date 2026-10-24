# 练习第二步（示意）：双会话对同一行裸 UPDATE，复现 lost update。
# 开两个真正的 psql 连接（两个终端），按 T1-T4 交替执行。
-- ── 会话A（T1）──
lab_mgmt=# BEGIN;
BEGIN
lab_mgmt=# UPDATE flow_demo SET result = 'A-改' WHERE id = 'R-ex-01';
UPDATE 1        -- 写入成功但未提交，行锁还在 A 手里
-- ── 会话B（T2）──
lab_mgmt=# BEGIN;
BEGIN
lab_mgmt=# UPDATE flow_demo SET result = 'B-改' WHERE id = 'R-ex-01';
（阻塞：等 A 的行锁，光标停住）
-- ── 会话A（T3）──
lab_mgmt=# COMMIT;
COMMIT
-- ── 会话B（T4，解除阻塞）──
UPDATE 1
lab_mgmt=# COMMIT;
COMMIT