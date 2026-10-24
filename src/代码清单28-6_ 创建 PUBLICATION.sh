# 检测业务系统主库配置逻辑复制

# 1. 创建逻辑复制用户
psql -h pg-primary -U postgres -c "
CREATE USER repl_lims WITH REPLICATION PASSWORD 'lims_repl_pass_2026';
GRANT CONNECT ON DATABASE lab_mgmt TO repl_lims;
GRANT USAGE ON SCHEMA public TO repl_lims;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO repl_lims;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO repl_lims;
"

# 2. 配置 wal_level
ALTER SYSTEM SET wal_level = logical;
SELECT pg_reload_conf();

# 3. 创建 samples 表的发布
psql -h pg-primary -d lab_mgmt -c "
DROP PUBLICATION IF EXISTS lims_samples_pub;
CREATE PUBLICATION lims_samples_pub FOR TABLE samples;
SELECT * FROM pg_publication_tables WHERE pubname = 'lims_samples_pub';
"

# 4. 确认复制槽（防止 WAL 堆积）
SELECT pg_create_logical_replication_slot('lims_slot', 'pgoutput');