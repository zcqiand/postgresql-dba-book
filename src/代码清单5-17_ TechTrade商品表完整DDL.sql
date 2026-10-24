CREATE TABLE techtrade.products (
    -- 主键使用IDENTITY，SQL标准语法
    product_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- 商品SKU，唯一编码
    product_sku VARCHAR(50) NOT NULL UNIQUE,
    -- 商品名称
    product_name VARCHAR(200) NOT NULL,
    -- 所属分类，外键关联
    category_id BIGINT NOT NULL,
    -- 商品价格，保留两位小数，检查约束确保非负
    price DECIMAL(12, 2) NOT NULL CHECK (price >= 0),
    -- 库存数量，整数非负
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    -- 上架状态
    is_active BOOLEAN DEFAULT FALSE,
    -- 创建时间
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    -- 更新时间
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    -- 外键约束：分类必须存在
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 创建必要的索引
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_active ON products(is_active) WHERE is_active = TRUE;