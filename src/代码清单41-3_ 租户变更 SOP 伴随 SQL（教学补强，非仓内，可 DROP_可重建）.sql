-- 教学补强：变更登记表，仓内没有，仅教学库使用，可 DROP 可重建。
-- 主键默认用 PG13+ 内置的 gen_random_uuid()，零扩展依赖，开箱即用
CREATE TABLE IF NOT EXISTS sop_change_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  change_type varchar(32) NOT NULL,
  target_key varchar(128) NOT NULL,
  approved_by varchar(64) NOT NULL,
  tested_in varchar(64) NOT NULL,
  executed_at timestamptz,
  rolled_back_at timestamptz,
  created_at timestamptz DEFAULT CURRENT_TIMESTAMP NOT NULL
);
-- 审批格：变更单先行，五格不全不放行
INSERT INTO sop_change_log (change_type, target_key, approved_by, tested_in)
VALUES ('tenant_create', 'tenant_key=demo_tenant', 'dba_lead', 'staging-1');
-- 执行格：创建走 AdminTenantsController（M00.F01.I02），DBA 手工只做核对
-- 核对格：在册且启用
SELECT tenant_key, name, status FROM tenant WHERE tenant_key = 'demo_tenant';
-- 删除类变更的半径预演（M00.F01.I04 的 deleteById 会带走谁，先数一遍）
SELECT 'member' AS cascade_to, count(*) FROM tenant_member m
  JOIN tenant t ON t.id = m.tenant_id WHERE t.tenant_key = 'demo_tenant'
UNION ALL
SELECT 'application', count(*) FROM tenant_application a
  JOIN tenant t ON t.id = a.tenant_id WHERE t.tenant_key = 'demo_tenant';