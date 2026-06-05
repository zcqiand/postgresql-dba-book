-- ========================================
-- TechTrade 电商平台数据库结构
-- 数据库版本：PostgreSQL 18.4
-- 创建时间：2026-06-05
-- ========================================

-- 1. 用户模块
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(128) NOT NULL,
    mobile VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE,
    nickname VARCHAR(50),
    user_level SMALLINT DEFAULT 1,
    status SMALLINT DEFAULT 1,
    last_login_at TIMESTAMP,
    last_login_ip VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS user_addresses (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) NOT NULL,
    receiver_name VARCHAR(50) NOT NULL,
    mobile VARCHAR(20) NOT NULL,
    province VARCHAR(20) NOT NULL,
    city VARCHAR(20) NOT NULL,
    district VARCHAR(20) NOT NULL,
    street_address VARCHAR(200) NOT NULL,
    postal_code VARCHAR(10),
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. 商品模块
CREATE TABLE IF NOT EXISTS category (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES category(id),
    name VARCHAR(100) NOT NULL,
    level SMALLINT NOT NULL DEFAULT 1,
    path VARCHAR(200),
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS spu (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES category(id),
    brand VARCHAR(50),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    main_image_url VARCHAR(500),
    status SMALLINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS sku (
    id SERIAL PRIMARY KEY,
    spu_id INTEGER REFERENCES spu(id) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    cost DECIMAL(10, 2),
    stock INTEGER NOT NULL DEFAULT 0,
    reserved_stock INTEGER NOT NULL DEFAULT 0,
    attributes JSONB NOT NULL DEFAULT '{}',
    status SMALLINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS review (
    id SERIAL PRIMARY KEY,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    user_id INTEGER REFERENCES users(id) NOT NULL,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    content TEXT,
    images JSONB DEFAULT '[]',
    is_anonymous BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. 订单模块
CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    order_no VARCHAR(32) UNIQUE NOT NULL,
    user_id INTEGER REFERENCES users(id) NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1,
    total_amount DECIMAL(10, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0,
    pay_amount DECIMAL(10, 2) NOT NULL,
    freight_amount DECIMAL(10, 2) DEFAULT 0,
    address_id INTEGER REFERENCES user_addresses(id),
    remark VARCHAR(500),
    paid_at TIMESTAMP,
    shipped_at TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) NOT NULL,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_log (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) NOT NULL,
    action VARCHAR(50) NOT NULL,
    operator_type SMALLINT NOT NULL,
    operator_id INTEGER,
    old_status SMALLINT,
    new_status SMALLINT NOT NULL,
    remark TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. 库存模块
CREATE TABLE IF NOT EXISTS stock_log (
    id SERIAL PRIMARY KEY,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    order_id INTEGER REFERENCES orders(id),
    change_type SMALLINT NOT NULL,
    quantity_before INTEGER NOT NULL,
    quantity_change INTEGER NOT NULL,
    quantity_after INTEGER NOT NULL,
    reason VARCHAR(200),
    operator_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- 索引创建
-- ========================================

-- 用户表索引
CREATE INDEX idx_users_mobile ON users(mobile);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_status ON users(status);

-- 地址表索引
CREATE INDEX idx_user_addresses_user_id ON user_addresses(user_id);

-- 商品分类索引（path 用于 ltree 查询）
CREATE INDEX idx_category_path ON category(path);
CREATE INDEX idx_category_parent_id ON category(parent_id);

-- SPU 索引
CREATE INDEX idx_spu_category_id ON spu(category_id);
CREATE INDEX idx_spu_brand ON spu(brand);
CREATE INDEX idx_spu_status ON spu(status);

-- SKU 索引
CREATE INDEX idx_sku_spu_id ON sku(spu_id);
CREATE INDEX idx_sku_code ON sku(code);
CREATE INDEX idx_sku_status ON sku(status);
-- JSONB 属性索引（支持按规格筛选）
CREATE INDEX idx_sku_attributes ON sku USING GIN (attributes);

-- 评价表索引
CREATE INDEX idx_review_sku_id ON review(sku_id);
CREATE INDEX idx_review_user_id ON review(user_id);

-- 订单表索引
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_order_no ON orders(order_no);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_created_at ON orders(created_at);

-- 订单项表索引
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_sku_id ON order_items(sku_id);

-- 订单日志索引
CREATE INDEX idx_order_log_order_id ON order_log(order_id);

-- 库存流水索引
CREATE INDEX idx_stock_log_sku_id ON stock_log(sku_id);
CREATE INDEX idx_stock_log_order_id ON stock_log(order_id);
CREATE INDEX idx_stock_log_created_at ON stock_log(created_at);