-- 代码清单34-2: 创建品类分区表

-- 创建父表（带分区键）
CREATE TABLE products (
    product_id BIGSERIAL,
    category_id INTEGER NOT NULL,
    brand_id INTEGER,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status SMALLINT DEFAULT 1,  -- 1=上架 2=下架 3=草稿
    price NUMERIC(10,2),
    price_range VARCHAR(20),
    search_vector TSVECTOR,
    sku_attrs JSONB DEFAULT '[]',
    dynamic_attrs JSONB DEFAULT '{}',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
) PARTITION BY LIST (category_id);

-- 创建分区：服装品类 (category_id = 1)
CREATE TABLE products_clothing PARTITION OF products
    FOR VALUES IN (1);

-- 创建分区：电子产品品类 (category_id = 2)
CREATE TABLE products_electronics PARTITION OF products
    FOR VALUES IN (2);

-- 创建分区：食品品类 (category_id = 3)
CREATE TABLE products_food PARTITION OF products
    FOR VALUES IN (3);

-- 创建默认分区（捕获未分类商品）
CREATE TABLE products_default PARTITION OF products DEFAULT;

-- 查看分区信息
SELECT 
    c.relname AS partition_name,
    pg_get_expr(c.relpartbound, c.oid) AS partition_bound,
    pg_size_pretty(pg_relation_size(c.oid)) AS size
FROM pg_class c
JOIN pg_inherits i ON c.oid = i.inhrelid
JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'products'
ORDER BY c.relname;