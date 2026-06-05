# TechTrade 备库订阅配置

# 1. 备库创建同结构表
psql -h pg-replica -U postgres -c "
CREATE DATABASE techtrade_bi;
\\c techtrade_bi
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);"

# 2. 创建 SUBSCRIPTION
psql -h pg-replica -U postgres -d techtrade_bi -c "
DROP SUBSCRIPTION IF EXISTS techtrade_products_sub;
CREATE SUBSCRIPTION techtrade_products_sub
CONNECTION 'host=pg-primary user=repl_techtrade password=tech_repl_pass_2026 dbname=techtrade'
PUBLICATION techtrade_products_pub
WITH (copy_data = true);
"

# 3. 监控复制状态
psql -h pg-replica -U postgres -d techtrade_bi -c "
SELECT
    subname,
    subenabled,
    pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) AS pending_bytes
FROM pg_stat_subscription;
"

# 4. 验证数据同步
psql -h pg-replica -d techtrade_bi -c "SELECT count(*) FROM products;"
psql -h pg-primary -d techtrade -c "SELECT count(*) FROM products;"