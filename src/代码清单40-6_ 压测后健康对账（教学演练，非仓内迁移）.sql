-- 对账一至三：37-7 的双写完整性与租户边界三条原样重跑，压测不能压出脏数据
-- 对账四：压测副产物体检（死元组与表膨胀）
SELECT relname, n_live_tup, n_dead_tup,
       pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_stat_user_tables
WHERE relname IN ('tenant_member', 'tenant_member_role', 'sys_role_menu', 'sys_menu')
ORDER BY n_dead_tup DESC;
-- 活跃连接残留检查：压测会话应已归零
SELECT count(*) AS active_conns FROM pg_stat_activity WHERE state = 'active';