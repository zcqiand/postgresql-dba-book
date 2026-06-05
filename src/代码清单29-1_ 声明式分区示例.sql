-- 声明式分区示例：订单表按月分区
CREATE TABLE orders (
    order_id    BIGSERIAL,
    created_at  TIMESTAMP NOT NULL,
    customer_id BIGINT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    status      VARCHAR(20) NOT NULL
) PARTITION BY RANGE (created_at);

-- 自动创建月度分区（需要应用层逻辑）
CREATE TABLE orders_2024_01 PARTITION OF orders
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');