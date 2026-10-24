$ psql -d identity_saas
-- 表族行数与体量盘点：n_live_tup 是估计值，刚 VACUUM 过的表最准
SELECT relname AS table_name,
       n_live_tup AS est_rows,
       pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_stat_user_tables
WHERE relname IN ('tenant', 'tenant_member', 'sys_user', 'sys_role', 'sys_menu',
                  'tenant_application', 'oauth_client', 'oauth_access_token',
                  'oauth_code', 'oauth_refresh_token')
ORDER BY n_live_tup DESC;
-- 盘点结果对照表37-1 补一列「容灾等级」，形成 identity_saas 分级清单：
-- 强一致表族任何一张都不允许落在异步链路上；oauth_code 明确标「不复制」