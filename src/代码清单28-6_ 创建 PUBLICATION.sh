# TechTrade 主库配置逻辑复制

# 1. 创建逻辑复制用户
psql -h pg-primary -U postgres -c "
CREATE USER repl_techtrade WITH REPLICATION PASSWORD 'tech_repl_pass_2026';
GRANT CONNECT ON DATABASE techtrade TO repl_techtrade;
GRANT USAGE ON SCHEMA public TO repl_techtrade;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO repl_techtrade;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO repl_techtrade;
"

# 2. 配置 wal_level
ALTER SYSTEM SET wal_level = logical;
SELECT pg_reload_conf();

# 3. 创建 products 表的发布
psql -h pg-primary -d techtrade -c "
DROP PUBLICATION IF EXISTS techtrade_products_pub;
CREATE PUBLICATION techtrade_products_pub FOR TABLE products;
SELECT * FROM pg_publication_tables WHERE pubname = 'techtrade_products_pub';
"

# 4. 确认复制槽（防止 WAL 堆积）
SELECT pg_create_logical_replication_slot('techtrade_slot', 'pgoutput');