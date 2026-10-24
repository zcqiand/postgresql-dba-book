# 练习第四步（示意）：用 pg_locks 亲眼看到行锁的持有与等待。
-- ── 会话A：锁住不提交 ──
lab_mgmt=# BEGIN;
lab_mgmt=# SELECT result FROM flow_demo WHERE id = 'R-ex-01' FOR UPDATE;
 result
---------
 A-改
(1 row)
-- A 不执行 COMMIT，保持持有锁。
-- ── 会话B：也执行同一句 FOR UPDATE（会挂起等待），再开第三个连接查 pg_locks ──
lab_mgmt=# SELECT locktype, relation::regclass AS rel, mode, granted
lab_mgmt-#   FROM pg_locks
lab_mgmt-#  WHERE relation = 'flow_demo'::regclass;