-- 商品规格表：不同类目有完全不同的规格结构
CREATE TABLE product_specs (
    product_id BIGINT PRIMARY KEY,
    category_id BIGINT,
    -- 固定字段
    product_name VARCHAR(200),
    -- 动态规格：用 JSONB 存储
    specifications JSONB
);

-- 手机品类：屏幕、处理器、内存、存储
INSERT INTO product_specs (product_id, category_id, specifications)
VALUES (
    1, 1,
    '{"屏幕": "6.7英寸", "处理器": "骁龙8 Gen3", "内存": "12GB", "存储": "256GB"}'::JSONB
);

-- 服装品类：尺码、颜色、材质、适合季节
INSERT INTO product_specs (product_id, category_id, specifications)
VALUES (
    2, 2,
    '{"尺码": ["S", "M", "L", "XL"], "颜色": ["黑色", "白色", "蓝色"], "材质": "纯棉", "适合季节": "春秋"}'::JSONB
);