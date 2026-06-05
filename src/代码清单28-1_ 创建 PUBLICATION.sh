# 在主库（Publisher）上创建发布
# PostgreSQL 18.4 环境

# 1. 连接到主库
psql -h pg-primary -U postgres -d techtrade

# 2. 创建逻辑复制用户（建议使用专门用户）
CREATE USER repl_user WITH REPLICATION PASSWORD 'repl_secure_pass';

# 3. 修改 wal_level 为 logical（需要重启或 reload）
ALTER SYSTEM SET wal_level = logical;
SELECT pg_reload_conf();

# 4. 创建发布（整库发布或表级发布）
# 整库发布
CREATE PUBLICATION db_publication FOR ALL TABLES;

# 表级发布（推荐，按需复制）
CREATE PUBLICATION orders_publication FOR TABLE orders, order_items;

# 注意：PostgreSQL 逻辑复制的 WHERE 子句仅支持行级过滤（WHERE column = value）
# 不支持按操作类型（INSERT/UPDATE/DELETE）过滤，那是外部工具（如 Debezium）的职责
CREATE PUBLICATION orders_active FOR TABLE orders WHERE (status = 'active');

# 5. 验证发布创建成功
SELECT * FROM pg_publication_tables;
# pubname  | schemaname | tablename
# orders_pub | public | orders