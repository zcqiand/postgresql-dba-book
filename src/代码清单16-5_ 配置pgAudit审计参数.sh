# 配置审计参数（使用 ALTER SYSTEM）
sudo -u postgres psql << 'EOF'
-- 审计范围：DDL + DML写操作 + 角色变更
-- 注意：不要轻易开启 READ 审计，会导致日志量暴增
ALTER SYSTEM SET pgaudit.log = 'ddl, write, role, misc';
-- 审计日志级别保持 log，便于统一收集
ALTER SYSTEM SET pgaudit.log_level = 'log';
-- 关闭系统目录审计（减少噪音）
ALTER SYSTEM SET pgaudit.log_catalog = 'off';
-- 为每个被引用的关系单独记录审计行
ALTER SYSTEM SET pgaudit.log_relation = 'on';
-- 重新加载配置（不需要重启）
SELECT pg_reload_conf();
EOF