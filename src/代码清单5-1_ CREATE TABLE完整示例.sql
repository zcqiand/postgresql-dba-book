CREATE TABLE techtrade.products (
    product_id BIGINT PRIMARY KEY,                    -- 主键：唯一标识
    product_name VARCHAR(200) NOT NULL,               -- 商品名称：必填
    category_id BIGINT REFERENCES categories(id),     -- 外键：关联分类表
    price DECIMAL(12, 2) CHECK (price >= 0),          -- 价格：非负约束
    stock_count INTEGER DEFAULT 0,                    -- 库存：默认值为0
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'discontinued')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);