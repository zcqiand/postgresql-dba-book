-- 40.5-a: 完成审计日志配置
-- 1) 安装并启用 pgaudit
CREATE EXTENSION IF NOT EXISTS pgaudit;

-- 2) 配置审计范围（所有写操作 + 会话信息）
ALTER SYSTEM SET pgaudit.log = 'write, session';
ALTER SYSTEM SET pgaudit.log_catalog = 'on';

-- 3) 创建审计日志查看视图（方便日常检查）
CREATE VIEW v_audit_recent AS
SELECT
    event_time,
    user_name,
    database_name,
    command_tag,
    object_type,
    object_name,
    statement
FROM pg_logdir_ls('/pgAudit/logs') AS f
JOIN pg_stat_activity ON pg_stat_activity.datname = 'tradb'
WHERE event_time > NOW() - INTERVAL '1 hour'
ORDER BY event_time DESC;

-- 4) 创建审计报告存储表
CREATE TABLE audit_reports (
    id SERIAL PRIMARY KEY,
    report_date DATE NOT NULL,
    total_write_ops INTEGER,
    failed_auth INTEGER,
    suspicious_queries TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);