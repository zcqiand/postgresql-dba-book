$ psql -d identity_saas
-- 故意更新一个不存在的成员：0 行命中，但 pgAudit 照记不误，
-- 这就是「全量」二字的含义（应用层拦截器只兜底真实发生的实体写入）
UPDATE tenant_member SET updated_at = now() WHERE member_name = 'audit_probe';
\q
$ grep -c "tenant_member" <审计日志目录>/postgresql-*.log
-- 期望：计数至少 1（示意）。对账口径：合规检查以库层全量日志为准，
-- 应用层数据用于还原「谁在业务里改的」操作链路