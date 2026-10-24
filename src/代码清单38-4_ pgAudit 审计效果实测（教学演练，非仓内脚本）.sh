$ psql -d identity_saas
SHOW pgaudit.log;
UPDATE sys_user SET email = email WHERE username = 'audit_probe';
\q
$ grep -c "audit_probe" <审计日志目录>/postgresql-*.log
-- 期望：计数大于 0（示意），说明库层全量审计已落盘。
-- 审计日志随流量膨胀，log 目录要进磁盘容量监控
-- （第 36 章监控栈的告警规则里加一条）