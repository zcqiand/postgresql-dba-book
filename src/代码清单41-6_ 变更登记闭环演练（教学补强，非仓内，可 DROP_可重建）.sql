-- 教学补强：把表41-1 的五格走全一遍（租户创建示例）。
-- RETURNING 不止给人看：\gset 把本次登记的 id 存进 psql 变量；41-3 的审批行
-- 与这里同键，UPDATE 带 id 限定才不会误关别人的行，这是 RETURNING 的实战用途
INSERT INTO sop_change_log (change_type, target_key, approved_by, tested_in)
VALUES ('tenant_create', 'tenant_key=demo_tenant', 'dba_lead', 'staging-1')
RETURNING id AS change_id, created_at AS change_at
\gset
-- （执行位：demo_tenant 走 AdminTenantsController 创建，DBA 不手工 INSERT 租户）
-- 验证位：巡检脚本复跑为 0，租户核对在册
SELECT tenant_key, status FROM tenant WHERE tenant_key = 'demo_tenant';
-- 关闭格：登记行落执行时间，闭环才算合上；id 限定保证只关自己这一行
UPDATE sop_change_log SET executed_at = now()
WHERE change_type = 'tenant_create'
  AND target_key = 'tenant_key=demo_tenant'
  AND executed_at IS NULL
  AND id = :change_id;