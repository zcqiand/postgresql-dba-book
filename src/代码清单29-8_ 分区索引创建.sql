-- 在主表上创建索引，自动应用到所有分区
CREATE INDEX idx_orders_created_at ON orders (created_at);
CREATE INDEX idx_orders_customer ON orders (customer_id);

-- 在特定分区上创建独立索引（该分区查询特殊优化）
CREATE INDEX idx_orders_north_2024 ON orders_north PARTITION OF orders
    FOR VALUES IN ('north') WHERE status = 'completed';

-- 分区独立索引查询示例
EXPLAIN SELECT * FROM orders WHERE customer_id = 12345 AND created_at >= '2024-01-01';