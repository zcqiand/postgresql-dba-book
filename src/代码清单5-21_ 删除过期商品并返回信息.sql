-- 删除商品并返回被删除的商品信息
DELETE FROM products
WHERE is_active = FALSE
  AND created_at < CURRENT_TIMESTAMP - INTERVAL '6 months'
RETURNING
    product_id,
    product_sku,
    product_name,
    '已删除' AS delete_status;