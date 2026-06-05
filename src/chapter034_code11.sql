-- 代码清单34-8: TechTrade 商品库完整建表脚本

-- 1. 创建商品表（带分区）
DROP TABLE IF EXISTS products CASCADE;

CREATE TABLE products (
    product_id BIGSERIAL,
    category_id INTEGER NOT NULL,
    brand_id INTEGER,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status SMALLINT DEFAULT 1 CHECK (status IN (1, 2, 3)),
    price NUMERIC(10,2),
    price_range VARCHAR(20),
    search_vector TSVECTOR,
    sku_attrs JSONB DEFAULT '[]',
    dynamic_attrs JSONB DEFAULT '{}',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
) PARTITION BY LIST (category_id);

-- 2. 创建品类分区
-- 服装 (1)
CREATE TABLE products_clothing PARTITION OF products FOR VALUES IN (1);
-- 电子 (2)
CREATE TABLE products_electronics PARTITION OF products FOR VALUES IN (2);
-- 食品 (3)
CREATE TABLE products_food PARTITION OF products FOR VALUES IN (3);
-- 家居 (4)
CREATE TABLE products_home PARTITION OF products FOR VALUES IN (4);
-- 默认分区
CREATE TABLE products_default PARTITION OF products DEFAULT;

-- 3. 创建索引
-- 3.1 JSONB GIN 索引
CREATE INDEX idx_products_sku_attrs ON products USING GIN (sku_attrs jsonb_path_ops);
CREATE INDEX idx_products_dynamic_attrs ON products USING GIN (dynamic_attrs);

-- 3.2 B-Tree 索引
CREATE INDEX idx_products_category_status ON products (category_id, status);
CREATE INDEX idx_products_brand ON products (brand_id);
CREATE INDEX idx_products_created ON products (created_at DESC);

-- 3.3 全文搜索索引
CREATE INDEX idx_products_search ON products USING GIN (search_vector);

-- 3.4 覆盖索引
CREATE INDEX idx_products_cover ON products (category_id, status, price_range) 
    INCLUDE (product_id, title, created_at);

-- 4. 创建全文搜索触发器
CREATE OR REPLACE FUNCTION products_search_trigger()
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := 
        setweight(to_tsvector('zhcfg', COALESCE(NEW.title, '')), 'A') ||
        setweight(to_tsvector('zhcfg', COALESCE(NEW.description, '')), 'B');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER products_search_update
    BEFORE INSERT OR UPDATE ON products
    FOR EACH ROW
    EXECUTE FUNCTION products_search_trigger();

-- 5. 创建更新时间戳触发器
CREATE OR REPLACE FUNCTION products_update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER products_update_trigger
    BEFORE UPDATE ON products
    FOR EACH ROW
    EXECUTE FUNCTION products_update_timestamp();

-- 6. 插入测试数据
DO $$
DECLARE
    colors TEXT[] := ARRAY['白色', '黑色', '红色', '蓝色', '绿色'];
    sizes TEXT[] := ARRAY['S', 'M', 'L', 'XL'];
BEGIN
    FOR i IN 1..10000 LOOP
        INSERT INTO products (category_id, brand_id, title, description, status, price, sku_attrs, dynamic_attrs)
        VALUES (
            (i % 4) + 1,  -- category_id 1-4
            (i % 100) + 1,  -- brand_id 1-100
            '商品' || i || ' - 测试商品标题',
            '这是商品' || i || '的详细描述，包含关键词用于全文搜索测试',
            1,  -- 上架状态
            (100 + (i % 900))::NUMERIC(10,2),  -- 价格 100-999
            -- 生成随机 SKU 属性
            (SELECT jsonb_agg(jsonb_build_object(
                'sku_id', 'SKU' || (i * 100 + j),
                'color', colors[1 + (j % 5)],
                'size', sizes[1 + (j % 4)],
                'price', (100 + (i % 900))::NUMERIC(10,2),
                'stock', (50 + (i * j) % 500)
            ))
            FROM generate_series(1, 3) AS j),
            -- 动态属性
            jsonb_build_object(
                'material', CASE i % 3 WHEN 0 THEN '纯棉' WHEN 1 THEN '涤纶' ELSE '混纺' END,
                'weight', (100 + (i % 200)) || 'g',
                'tags', ARRAY['商品' || (i % 10), '热卖'],
                'customization', jsonb_build_object(
                    'embroidery', i % 2 = 0,
                    'logo_upload', i % 3 = 0
                )
            )
        );
    END LOOP;
END $$;

-- 7. 分析表统计信息
ANALYZE products;

-- 8. 查看表大小和行数
SELECT 
    schemaname,
    relname,
    n_live_tup AS row_count,
    pg_size_pretty(pg_relation_size(relid)) AS table_size
FROM pg_stat_user_tables
WHERE relname LIKE 'products%'
ORDER BY relname;