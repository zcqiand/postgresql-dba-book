-- 代码清单34-3: JSONB属性存储与查询

-- 插入商品（含SKU属性）
INSERT INTO products (category_id, brand_id, title, sku_attrs, dynamic_attrs)
VALUES (
    1,  -- 服装品类
    100,  -- 品牌ID
    '夏季男士T恤 纯棉透气 休闲百搭',
    -- SKU变体数组
    '[
        {"sku_id": "SKU001", "color": "白色", "size": "S", "price": 89.00, "stock": 200},
        {"sku_id": "SKU002", "color": "白色", "size": "M", "price": 89.00, "stock": 350},
        {"sku_id": "SKU003", "color": "白色", "size": "L", "price": 89.00, "stock": 150},
        {"sku_id": "SKU004", "color": "黑色", "size": "M", "price": 99.00, "stock": 280},
        {"sku_id": "SKU005", "color": "黑色", "size": "L", "price": 99.00, "stock": 120}
    ]'::JSONB,
    -- 动态属性
    '{
        "material": "100%纯棉",
        "weight": "180g",
        "wash_instruction": "40度水温手洗",
        "tags": ["爆款", "新品", "夏季热卖"],
        "customization": {
            "embroidery": true,
            "logo_upload": true,
            "custom_text_max_length": 10
        }
    }'::JSONB
);

-- JSONB属性查询示例

-- 1. 查询所有白色T恤（颜色筛选）
SELECT product_id, title,
    sku_attrs -> '$.[*] ? (@.color == "白色")' AS white_skus
FROM products
WHERE category_id = 1
  AND sku_attrs @> '[{"color": "白色"}]';

-- 2. 查询有印花定制功能的商品
SELECT product_id, title
FROM products
WHERE dynamic_attrs @> '{"customization": {"embroidery": true}}';

-- 3. 查询标签包含"爆款"的商品
SELECT product_id, title,
    dynamic_attrs -> 'tags' AS tags
FROM products
WHERE dynamic_attrs -> 'tags' ? '爆款';

-- 4. 查询库存低于100的SKU
SELECT 
    product_id,
    jsonb_array_elements(sku_attrs) ->> 'sku_id' AS sku_id,
    jsonb_array_elements(sku_attrs) ->> 'color' AS color,
    (jsonb_array_elements(sku_attrs) ->> 'stock')::INTEGER AS stock
FROM products
WHERE category_id = 1
  AND (jsonb_array_elements(sku_attrs) ->> 'stock')::INTEGER < 100;

-- 5. 更新SKU库存
UPDATE products
SET sku_attrs = (
    SELECT jsonb_agg(
        CASE WHEN elem ->> 'sku_id' = 'SKU002' 
             THEN jsonb_set(elem, '{stock}', '280') 
             ELSE elem 
        END
    )
    FROM jsonb_array_elements(sku_attrs) AS elem
)
WHERE product_id = 1;

-- 6. 批量更新动态属性（添加新标签）
UPDATE products
SET dynamic_attrs = jsonb_set(dynamic_attrs, '{tags,-1}', '"热卖推荐"')
WHERE category_id = 1 AND status = 1;

COMMENT ON COLUMN products.sku_attrs IS 'SKU变体数组，每元素包含sku_id/color/size/price/stock';
COMMENT ON COLUMN products.dynamic_attrs IS '动态扩展属性，包含material/tags/customization等';
<!-- src:kp-034-01, kp-034-04 -->