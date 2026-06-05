-- 40.2-a: 查看当前监控开销
-- 创建只读监控用户（隔离业务影响）
CREATE ROLE monitor_read WITH LOGIN PASSWORD 'monitor_secure_pass_2024';
GRANT CONNECT ON DATABASE tradb TO monitor_read;
GRANT USAGE ON SCHEMA pg_catalog TO monitor_read;
GRANT SELECT ON pg_stat_bgwriter TO monitor_read;
GRANT SELECT ON pg_stat_database TO monitor_read;

-- 限制并发连接数，防止监控采集耗尽连接池
ALTER ROLE monitor_read CONNECTION LIMIT 10;