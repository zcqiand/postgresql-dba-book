-- 插入手机类商品
INSERT INTO techtrade.products (product_id, product_name, category_id, price, stock_count, extra_attributes)
VALUES (
    1001,
    'SmartPhone X12 Pro',
    1,
    4999.00,
    50,
    '{
        "screen_size": "6.7英寸",
        "processor": "Snapdragon 8 Gen 3",
        "ram": "12GB",
        "storage": "256GB",
        "battery": "5000mAh",
        "features": ["5G", "无线充电", "NFC"]
    }'::JSONB
);

-- 插入服装类商品（属性结构不同）
INSERT INTO techtrade.products (product_id, product_name, category_id, price, stock_count, extra_attributes)
VALUES (
    2001,
    '户外运动夹克',
    2,
    399.00,
    100,
    '{
        "sizes": ["S", "M", "L", "XL", "XXL"],
        "colors": ["深蓝", "黑色", "军绿"],
        "material": "Gore-Tex 防水面料",
        "season": "秋冬"
    }'::JSONB
);