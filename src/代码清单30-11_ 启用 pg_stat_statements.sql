\c identity_saas
CREATE EXTENSION pg_stat_statements;

-- 查看统计
SELECT query, calls, total_exec_time
FROM pg_stat_statements
LIMIT 5;