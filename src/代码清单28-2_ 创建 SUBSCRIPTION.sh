# 在备库（Subscriber）上创建订阅
# 备库可以是 PostgreSQL 不同版本

# 1. 创建空表结构（逻辑复制不复制 DDL）
psql -h pg-subscriber -U postgres -d techtrade_replica -c "
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
"

# 2. 创建 SUBSCRIPTION
CREATE SUBSCRIPTION orders_sub
CONNECTION 'host=pg-primary port=5432 dbname=techtrade user=repl_user password=repl_secure_pass'
PUBLICATION orders_publication;

# 3. 验证订阅状态
SELECT * FROM pg_stat_subscription;
# subid | subname | pid | relid | received_lsn | latest_end_lsn
#  12345 | orders_sub | 67890 |  | 0/3A000000 | 0/3B000000

# 4. 检查复制延迟
SELECT
    subname,
    received_lsn,
    latest_end_lsn,
    pg_wal_lsn_diff(latest_end_lsn, received_lsn) AS replication_lag_bytes
FROM pg_stat_subscription;

# 5. 如果发现问题，手动重置订阅
ALTER SUBSCRIPTION orders_sub DISABLE;
ALTER SUBSCRIPTION orders_sub ENABLE;