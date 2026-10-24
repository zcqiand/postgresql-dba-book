-- 创建监控用户（最小权限原则）
CREATE USER monitor WITH LOGIN PASSWORD 'MonitorPassword123';
GRANT pg_read_all_settings TO monitor;
GRANT pg_monitor TO monitor;
GRANT SELECT ON pg_stat_database TO monitor;
GRANT SELECT ON pg_stat_bgwriter TO monitor;
GRANT SELECT ON pg_stat_activity TO monitor;
GRANT SELECT ON pg_stat_replication TO monitor;
GRANT EXECUTE ON pg_stat_reset() TO monitor;

-- 如果需要监控 pg_stat_statements
GRANT SELECT ON pg_stat_statements TO monitor;