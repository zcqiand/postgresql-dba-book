-- TechTrade 电商平台数据库 DDL
-- 版本：PostgreSQL 18.4

-- 创建模式（如果不存在）
CREATE SCHEMA IF NOT EXISTS techtrade;

-- ============================================================
-- 1. 用户表（users）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.users (
    user_id    BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    username   VARCHAR(50) NOT NULL UNIQUE,
    email      VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone      VARCHAR(20),
    status     VARCHAR(20) NOT NULL DEFAULT 'active'
                CHECK (status IN ('active', 'frozen', 'deleted')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_login_at TIMESTAMPTZ
);

-- ============================================================
-- 2. 商品分类表（categories）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.categories (
    category_id   BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    category_name VARCHAR(100) NOT NULL,
    parent_id     BIGINT REFERENCES techtrade.categories(category_id),
    level         SMALLINT NOT NULL DEFAULT 1,
    sort_order    INT NOT NULL DEFAULT 0,
    is_active     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- 3. 商品表（products）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.products (
    product_id    BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    product_name  VARCHAR(255) NOT NULL,
    product_code  VARCHAR(50) NOT NULL UNIQUE,
    category_id   BIGINT REFERENCES techtrade.categories(category_id),
    price         DECIMAL(12, 2) NOT NULL CHECK (price >= 0),
    stock         INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    status        SMALLINT NOT NULL DEFAULT 1 CHECK (status IN (0, 1)),
    attributes    JSONB,
    description   TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 为 JSONB 属性字段创建 GIN 索引
CREATE INDEX idx_products_attributes ON techtrade.products USING GIN (attributes);

-- ============================================================
-- 4. 订单主表（orders）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.orders (
    order_id       BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_no       VARCHAR(50) NOT NULL UNIQUE,
    user_id        BIGINT NOT NULL REFERENCES techtrade.users(user_id),
    total_amount   DECIMAL(12, 2) NOT NULL CHECK (total_amount >= 0),
    paid_amount    DECIMAL(12, 2) NOT NULL CHECK (paid_amount >= 0),
    status         VARCHAR(20) NOT NULL DEFAULT 'pending'
                   CHECK (status IN ('pending', 'paid', 'shipped',
                                    'delivered', 'cancelled', 'refunded')),
    shipping_address JSONB NOT NULL,
    payment_method VARCHAR(20),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    paid_at        TIMESTAMPTZ,
    shipped_at     TIMESTAMPTZ,
    delivered_at   TIMESTAMPTZ
);

-- 为订单编号创建索引
CREATE INDEX idx_orders_order_no ON techtrade.orders(order_no);
CREATE INDEX idx_orders_user_id ON techtrade.orders(user_id);

-- ============================================================
-- 5. 订单明细表（order_items）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.order_items (
    item_id      BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id     BIGINT NOT NULL REFERENCES techtrade.orders(order_id),
    product_id   BIGINT NOT NULL REFERENCES techtrade.products(product_id),
    quantity     INT NOT NULL CHECK (quantity > 0),
    unit_price   DECIMAL(12, 2) NOT NULL CHECK (unit_price >= 0),
    subtotal     DECIMAL(12, 2) NOT NULL CHECK (subtotal >= 0)
);

CREATE INDEX idx_order_items_order_id ON techtrade.order_items(order_id);

-- ============================================================
-- 6. 库存变动记录表（inventory_log）
-- ============================================================
CREATE TABLE IF NOT EXISTS techtrade.inventory_log (
    log_id       BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    product_id   BIGINT NOT NULL REFERENCES techtrade.products(product_id),
    change_qty   INT NOT NULL,
    stock_before INT NOT NULL,
    stock_after  INT NOT NULL,
    reason       VARCHAR(20) NOT NULL
                CHECK (reason IN ('order', 'restock', 'adjust', 'return')),
    order_id     BIGINT REFERENCES techtrade.orders(order_id),
    operator_id  BIGINT REFERENCES techtrade.users(user_id),
    created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_inventory_log_product_id ON techtrade.inventory_log(product_id);