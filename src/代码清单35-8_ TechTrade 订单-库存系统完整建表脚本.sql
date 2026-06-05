
-- 1. 创建产品表（带库存）
DROP TABLE IF EXISTS products CASCADE;

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    title VARCHAR(200) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    version INTEGER NOT NULL DEFAULT 1,  -- 乐观锁版本号
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. 创建订单表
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
    version INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 3. 创建预扣减表
DROP TABLE IF EXISTS inventory_prelock CASCADE;

CREATE TABLE inventory_prelock (
    prelock_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    order_no VARCHAR(32),
    quantity INTEGER NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1,
    expires_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. 创建序列（订单号）
DROP SEQUENCE IF EXISTS seq_order_no;
CREATE SEQUENCE seq_order_no START 1;

-- 5. 创建索引
CREATE INDEX idx_orders_user ON orders (user_id);
CREATE INDEX idx_orders_product ON orders (product_id);
CREATE INDEX idx_orders_status ON orders (status);
CREATE INDEX idx_prelock_expires ON inventory_prelock (expires_at) WHERE status = 1;
CREATE INDEX idx_prelock_product ON inventory_prelock (product_id, status);

-- 6. 插入测试数据
INSERT INTO products (category_id, title, price, stock) VALUES
(1, 'iPhone 15 Pro 256GB', 8999.00, 100),
(2, 'MacBook Air M3', 9999.00, 50),
(1, 'AirPods Pro 2', 1899.00, 200);

-- 7. 创建悲观锁函数
CREATE OR REPLACE FUNCTION create_order_pessimistic(
    p_user_id BIGINT, p_product_id BIGINT, p_sku_id VARCHAR(32), p_quantity INTEGER
) RETURNS BIGINT AS $$
DECLARE v_order_id BIGINT; v_stock INTEGER; v_price NUMERIC(10,2);
BEGIN
    BEGIN
    SELECT price, stock INTO v_price, v_stock FROM products WHERE product_id = p_product_id FOR UPDATE;
    IF v_stock < p_quantity THEN RAISE EXCEPTION '库存不足'; END IF;
    UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;
    INSERT INTO orders (order_no, user_id, product_id, sku_id, quantity, unit_price, total_amount, status)
    VALUES ('ORD'||TO_CHAR(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS')||LPAD(nextval('seq_order_no')::TEXT,6,'0'),
            p_user_id, p_product_id, p_sku_id, p_quantity, v_price, v_price * p_quantity, 1)
    RETURNING order_id INTO v_order_id;
    COMMIT;
    RETURN v_order_id;
    EXCEPTION WHEN OTHERS THEN ROLLBACK; RAISE;
    END;
$$ LANGUAGE plpgsql;

-- 8. 创建乐观锁函数
CREATE OR REPLACE FUNCTION create_order_optimistic(
    p_user_id BIGINT, p_product_id BIGINT, p_sku_id VARCHAR(32), p_quantity INTEGER
) RETURNS BIGINT AS $$
DECLARE v_order_id BIGINT; v_stock INTEGER; v_price NUMERIC(10,2); v_version INTEGER;
BEGIN
    BEGIN
    SELECT price, stock, version INTO v_price, v_stock, v_version FROM products WHERE product_id = p_product_id;
    IF v_stock < p_quantity THEN RAISE EXCEPTION '库存不足'; END IF;
    UPDATE products SET stock = stock - p_quantity, version = version + 1
    WHERE product_id = p_product_id AND version = v_version;
    IF NOT FOUND THEN RAISE EXCEPTION '并发冲突，请重试'; END IF;
    INSERT INTO orders (order_no, user_id, product_id, sku_id, quantity, unit_price, total_amount, status)
    VALUES ('ORD'||TO_CHAR(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS')||LPAD(nextval('seq_order_no')::TEXT,6,'0'),
            p_user_id, p_product_id, p_sku_id, p_quantity, v_price, v_price * p_quantity, 1)
    RETURNING order_id INTO v_order_id;
    COMMIT;
    RETURN v_order_id;
    EXCEPTION WHEN OTHERS THEN ROLLBACK; RAISE;
    END;
$$ LANGUAGE plpgsql;

COMMENT ON TABLE orders IS 'TechTrade订单表：支持悲观锁和乐观锁两种并发控制';
COMMENT ON FUNCTION create_order_pessimistic IS '悲观锁实现：SELECT FOR UPDATE';
COMMENT ON FUNCTION create_order_optimistic IS '乐观锁实现：版本号机制';