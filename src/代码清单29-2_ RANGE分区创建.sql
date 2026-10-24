-- 1. 创建主表（按订单日期 RANGE 分区）
CREATE TABLE orders (
    order_id    BIGSERIAL,
    created_at  TIMESTAMP NOT NULL,
    customer_id BIGINT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    status      VARCHAR(20) NOT NULL DEFAULT 'pending',
    PRIMARY KEY (order_id, created_at)
) PARTITION BY RANGE (created_at);

-- 2. 创建月度分区（建议提前创建未来3个月的分区）
CREATE TABLE orders_2024_01 PARTITION OF orders
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
CREATE TABLE orders_2024_02 PARTITION OF orders
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');
CREATE TABLE orders_2024_03 PARTITION OF orders
    FOR VALUES FROM ('2024-03-01') TO ('2024-04-01');

-- 3. 验证分区结构
\d+ orders