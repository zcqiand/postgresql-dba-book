-- 创建一个带 JSONB 属性的商品表
CREATE TABLE techtrade.products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(200),
    extra_attributes JSONB
);

-- 插入带 JSONB 的记录
INSERT INTO techtrade.products (product_id, product_name, extra_attributes)
VALUES (
    1001,
    'Wireless Headphones',
    '{
        "brand": "AudioMax",
        "color": "black",
        "features": ["noise_cancellation", "bluetooth_5.3"],
        "specs": {
            "weight": "250g",
            "battery": "40h"
        },
        "rating": 4.5
    }'::JSONB
);

-- 使用 ->> 获取文本
SELECT extra_attributes->>'brand' FROM techtrade.products WHERE product_id = 1001;

-- 使用 #> 获取嵌套路径
SELECT extra_attributes #> '{"specs", "weight"}' FROM techtrade.products WHERE product_id = 1001;