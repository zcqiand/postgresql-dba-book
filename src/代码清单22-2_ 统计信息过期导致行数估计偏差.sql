-- orders 表原有 10 万行，导入 90 万行后未更新统计信息
INSERT INTO orders (customer_id, product_id, quantity, total_amount, order_time)
SELECT random() * 50000, random() * 10000, (random() * 10)::int,
       (random() * 5000)::numeric(10,2),
       NOW() - (random() * interval '90 days')
FROM generate_series(1, 900000);

-- 查看优化器的行数估算 vs 实际行数
EXPLAIN ANALYZE
SELECT * FROM orders WHERE customer_id = 12345;

-- 旧统计信息下：rows=2（估算），actual=20
-- Seq Scan on orders (cost=0.00..2345.00 rows=2 loops=1)
-- Execution Time: 185.42 ms