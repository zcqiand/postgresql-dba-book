# 1. 主库批量插入
psql -h pg-primary -d techtrade -c "
INSERT INTO products (name, price, stock)
SELECT 
    'Batch Product ' || generate_series,
    (random() * 1000)::decimal(10,2),
    (random() * 1000)::integer
FROM generate_series(1, 1000);
"

# 2. 监控复制延迟
psql -h pg-replica -U postgres -d techtrade_bi -c "
SELECT 
    subname,
    pg_wal_lsn_diff(pg_current_wal_lsn(), received_lsn) AS pending_bytes
FROM pg_stat_subscription;
"

# 3. 验证数据完整性
psql -h pg-primary -d techtrade -c "SELECT count(*) FROM products;" 
psql -h pg-replica -d techtrade_bi -c "SELECT count(*) FROM products;"
-- 两边数量应该一致