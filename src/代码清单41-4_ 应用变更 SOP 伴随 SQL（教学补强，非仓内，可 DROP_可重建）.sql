-- 教学补强：登记复用 41-3 的 sop_change_log
INSERT INTO sop_change_log (change_type, target_key, approved_by, tested_in)
VALUES ('app_subscribe', 'tenant=demo_tenant/client=portal_web', 'dba_lead', 'staging-1');
-- 审批前置校验（与 TenantApplicationsController 的入口判据同款，M00.F05.I03：
-- 未知 clientId 在仓内是 404，审批阶段提前拦下）
SELECT c.client_id FROM oauth_client c
WHERE c.client_id = 'portal_web'
  AND NOT EXISTS (
    SELECT 1 FROM tenant_application a
    JOIN tenant t ON t.id = a.tenant_id
    WHERE a.client_id = c.client_id AND t.tenant_key = 'demo_tenant');
-- 执行格：订阅走入口完成；核对格：订阅行与启停位一次看全
SELECT a.client_id, a.status, c.status AS client_status
FROM tenant_application a
JOIN tenant t ON t.id = a.tenant_id
JOIN oauth_client c ON c.client_id = a.client_id
WHERE t.tenant_key = 'demo_tenant';