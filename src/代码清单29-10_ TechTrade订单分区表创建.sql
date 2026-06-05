-- TechTrade 订单分区表
CREATE TABLE orders (
    order_id       BIGSERIAL,
    created_at     TIMESTAMP NOT NULL DEFAULT NOW(),
    customer_id    BIGINT NOT NULL,
    status         VARCHAR(20) NOT NULL DEFAULT 'pending',
    total_amount   NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(20),
    shipping_addr  TEXT,
    PRIMARY KEY (order_id, created_at)
) PARTITION BY RANGE (created_at);

-- 创建索引（自动覆盖所有分区）
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status ON orders (status);

-- 创建2024年1月到2026年12月的月度分区
DO $$
DECLARE
    start_date DATE := '2024-01-01';
    end_date DATE;
    partition_name TEXT;
    i INTEGER;
BEGIN
    FOR i IN 0..35 LOOP
        start_date := DATE '2024-01-01' + (i || ' months')::INTERVAL;
        end_date := start_date + '1 month'::INTERVAL;
        partition_name := 'orders_' || TO_CHAR(start_date, 'YYYY_MM');

        EXECUTE FORMAT (
            'CREATE TABLE %I PARTITION OF orders FOR VALUES FROM (%L) TO (%L)',
            partition_name,
            start_date,
            end_date
        );
    END LOOP;
END $$;

-- 验证分区结构
\d+ orders