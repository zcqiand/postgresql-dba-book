-- 教学示意（非仓内迁移）：READ COMMITTED（PG 默认隔离级别）下的读-判-写竞争窗口。
-- 状态值一律写小写 wire 值；id 请替换成你库里真实的接样单主键。
-- 请开两个真正的 psql 连接（两个终端），按 T1-T5 交替执行。
-- ── 会话A（T1）：开事务并读当前状态 ──
lab_mgmt=# BEGIN;
lab_mgmt=# SELECT flow_status FROM sample_receipts WHERE id = 'R-flow-demo-01';
 flow_status
-------------
 receiving
(1 row)
-- ── 会话B（T2）：几乎同时，也读 ──
lab_mgmt=# BEGIN;
lab_mgmt=# SELECT flow_status FROM sample_receipts WHERE id = 'R-flow-demo-01';
 flow_status
-------------
 receiving        -- A 未提交也未修改，B 读到的同样是旧值 receiving
(1 row)
-- ── 会话B（T3）：推进并提交 ──
lab_mgmt=# UPDATE sample_receipts SET flow_status = 'task_assignment', updated_at = now()
lab_mgmt-#   WHERE id = 'R-flow-demo-01';
UPDATE 1
lab_mgmt=# COMMIT;
-- ── 会话A（T4）：此刻才写。应用层手里的判断还是 T1 的 receiving，早已过期 ──
lab_mgmt=# UPDATE sample_receipts SET flow_status = 'task_assignment', updated_at = now()
lab_mgmt-#   WHERE id = 'R-flow-demo-01';
UPDATE 1          -- 裸 UPDATE 不检查前置状态：B 的推进结果被 A 盲目覆盖（lost update）
lab_mgmt=# COMMIT;
-- ── 会话A（T5，对照路径）：另开一场实验，先复位回 T3 结束时的 receiving，
-- 再把 T4 那条裸 UPDATE 换成带前置状态的条件更新 ──
lab_mgmt=# UPDATE sample_receipts SET flow_status = 'task_assignment', updated_at = now()
lab_mgmt-#   WHERE id = 'R-flow-demo-01' AND flow_status = 'receiving';
UPDATE 0          -- 拿到行锁后按最新已提交版本重查 WHERE：receiving 已不成立，写入被拒