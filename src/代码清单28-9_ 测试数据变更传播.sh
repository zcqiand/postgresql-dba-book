# 1. 主库插入测试数据
psql -h pg-primary -d techtrade -c "
INSERT INTO products (name, price, stock) 
VALUES ('Test Product for Replication', 99.99, 100)
RETURNING id, name, price, stock;
"

# 2. 等待约1秒后，在备库验证数据是否到达
psql -h pg-replica -d techtrade_bi -c "
SELECT * FROM products WHERE name LIKE 'Test Product%';
"

# 3. 主库更新数据
psql -h pg-primary -d techtrade -c "
UPDATE products SET price = 88.88, stock = 50 
WHERE name LIKE 'Test Product%';
"

# 4. 备库验证更新是否同步
psql -h pg-replica -d techtrade_bi -c "
SELECT * FROM products WHERE name LIKE 'Test Product%';
"

# 5. 主库删除数据
psql -h pg-primary -d techtrade -c "
DELETE FROM products WHERE name LIKE 'Test Product%';
"

# 6. 备库验证删除是否同步
psql -h pg-replica -d techtrade_bi -c "
SELECT count(*) FROM products WHERE name LIKE 'Test Product%';
-- 期望结果：0