# TechTrade 逻辑复制实战
# 场景：products 表同步到 BI 库

# 1. 确认主库（PG 18.4）和备库（PG 16.x）连通性
pg_isready -h pg-primary -p 5432
pg_isready -h pg-replica -p 5432

# 2. 验证用户权限
psql -h pg-primary -U postgres -c "SELECT rolreplication FROM pg_roles WHERE rolname = 'repl_user';"
psql -h pg-primary -U postgres -c "GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO repl_user;"

# 3. 验证 wal_level
SHOW wal_level;
# logical 正确

# 4. 确认 products 表存在主键（逻辑复制必须有主键或 REPLICA IDENTITY）
psql -h pg-primary -d techtrade -c "\d products"
# Key: PRIMARY KEY (id)  ✓