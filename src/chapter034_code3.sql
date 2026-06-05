-- 代码清单34-1: TechTrade 商品库架构概述
-- 表结构：products（主商品表）+ product_categories（品类表）

-- 1. 创建分区表（按 category_id LIST 分区）
CREATE TABLE products (
    product_id BIGSERIAL,
    category_id INTEGER NOT NULL,
    brand_id INTEGER,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status SMALLINT DEFAULT 1,
    price_range VARCHAR(20),  -- 价位：低端/中端/高端
    search_vector TSVECTOR,    -- 全文搜索向量
    sku_attrs JSONB DEFAULT '{}',   -- SKU变体属性
    dynamic_attrs JSONB DEFAULT '{}', -- 动态扩展属性
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
) PARTITION BY LIST (category_id);

-- 2. 创建品类表（参考表）
CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES product_categories(category_id),
    level SMALLINT NOT NULL DEFAULT 1,
    is_leaf BOOLEAN DEFAULT FALSE
);

-- 3. 创建索引
-- 3.1 GIN索引：支持JSONB属性查询
CREATE INDEX idx_products_sku_attrs ON products USING GIN (sku_attrs jsonb_path_ops);
CREATE INDEX idx_products_dynamic_attrs ON products USING GIN (dynamic_attrs);

-- 3.2 B-Tree索引：支持结构化查询
CREATE INDEX idx_products_category_status ON products (category_id, status);
CREATE INDEX idx_products_brand ON products (brand_id);
CREATE INDEX idx_products_created ON products (created_at DESC);

-- 3.3 全文搜索索引
CREATE INDEX idx_products_search ON products USING GIN (search_vector);

-- 3.4 覆盖索引：热门查询覆盖
CREATE INDEX idx_products_cover ON products (category_id, status, price_range) 
    INCLUDE (product_id, title, created_at);

COMMENT ON TABLE products IS 'TechTrade商品主表，按品类LIST分区';
COMMENT ON COLUMN products.sku_attrs IS 'SKU变体数组：[{sku_id, color, size, price, stock}]';
COMMENT ON COLUMN products.dynamic_attrs IS '动态属性：{material, weight, tags, ...}';
COMMENT ON COLUMN products.search_vector IS '全文搜索向量，由触发器维护';
<!-- src:kp-034-01, kp-034-02, kp-034-03 -->