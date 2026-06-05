-- 更新商品价格并返回更新前后的值
UPDATE products
SET price = price * 0.9,  -- 打9折
    updated_at = CURRENT_TIMESTAMP
WHERE category_id = 1 AND is_active = TRUE
RETURNING
    product_id,
    product_name,
    price AS new_price;