-- 商品主表（通用属性 + JSONB动态属性）
CREATE TABLE techtrade.products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id BIGINT NOT NULL,
    price DECIMAL(12, 2) NOT NULL CHECK (price >= 0),
    stock_count INTEGER NOT NULL DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active',
    extra_attributes JSONB,  -- 动态扩展属性
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- GIN 索引加速 JSONB 查询
CREATE INDEX idx_products_extra_attrs ON techtrade.products USING GIN (extra_attributes);