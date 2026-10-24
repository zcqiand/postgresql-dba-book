-- TechTrade 商品表设计
CREATE TABLE techtrade.products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,    -- 固定：商品名
    category_id BIGINT NOT NULL,            -- 固定：分类ID
    price DECIMAL(12, 2) NOT NULL,         -- 固定：价格
    stock_count INTEGER NOT NULL DEFAULT 0,  -- 固定：库存
    status VARCHAR(20) DEFAULT 'active',    -- 固定：状态

    -- 动态：规格参数（不同类目结构不同）
    extra_specs JSONB,

    -- 动态：标签列表（数量不固定）
    tags JSONB DEFAULT '[]'::JSONB,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);