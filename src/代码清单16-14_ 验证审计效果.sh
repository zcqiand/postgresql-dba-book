sudo -u postgres psql -d techtrade << 'EOSQL'
-- 执行测试操作
INSERT INTO orders (user_id, total_amount, status)
VALUES (999, 99.99, 'pending');

UPDATE orders SET status = 'paid' WHERE user_id = 999;

SELECT count(*) FROM orders WHERE user_id = 999;
EOSQL

# 查看审计日志（筛选最近的审计记录）
sudo grep "AUDIT" /var/log/postgresql/postgresql-18-*.log | tail -10