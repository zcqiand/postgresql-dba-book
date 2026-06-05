
DROP TABLE IF EXISTS orders CASCADE;

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_no VARCHAR(32) NOT NULL UNIQUE,
    user_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    sku_id VARCHAR(32),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1,
    -- status: 1=待支付 2=已支付 3=已取消 4=退款中 5=已退款
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version INTEGER NOT NULL DEFAULT 1,  -- 乐观锁版本号
    CONSTRAINT fk_orders_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

COMMENT ON TABLE orders IS 'TechTrade订单表，含乐观锁版本号';
COMMENT ON COLUMN orders.status IS '订单状态：1=待支付 2=已支付 3=已取消 4=退款中 5=已退款';
COMMENT ON COLUMN orders.version IS '乐观锁版本号，用于并发控制';