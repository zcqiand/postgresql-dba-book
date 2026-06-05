-- 订单主表
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_no VARCHAR(32) UNIQUE NOT NULL,        -- 订单号（唯一索引）
    user_id INTEGER REFERENCES users(id) NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1,
    total_amount DECIMAL(10, 2) NOT NULL,        -- 订单总金额
    discount_amount DECIMAL(10, 2) DEFAULT 0,    -- 优惠金额
    pay_amount DECIMAL(10, 2) NOT NULL,          -- 实付金额
    freight_amount DECIMAL(10, 2) DEFAULT 0,     -- 运费
    address_id INTEGER REFERENCES user_addresses(id),
    remark VARCHAR(500),
    paid_at TIMESTAMP,                           -- 支付时间
    shipped_at TIMESTAMP,                       -- 发货时间
    completed_at TIMESTAMP,                     -- 完成时间
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 订单项表
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) NOT NULL,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,               -- 购买单价（下单时锁定）
    quantity INTEGER NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,            -- 小计金额
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 订单操作日志表（状态变更历史）
CREATE TABLE order_log (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) NOT NULL,
    action VARCHAR(50) NOT NULL,
    operator_type SMALLINT NOT NULL,             -- 1:买家 2:卖家 3:系统
    operator_id INTEGER,
    old_status SMALLINT,
    new_status SMALLINT NOT NULL,
    remark TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);