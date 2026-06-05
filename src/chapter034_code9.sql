-- JSONB 最佳实践示例

-- ✅ 推荐：扁平化设计
{
  "color": "红色",
  "size": "M",
  "material": "纯棉"
}

-- ❌ 不推荐：深层嵌套
{
  "variants": [
    {
      "options": {
        "color": {
          "value": "红色",
          "code": "RED"
        }
      }
    }
  ]
}

-- 监控 JSONB 字段大小
SELECT 
    product_id,
    pg_column_size(sku_attrs) AS sku_size,
    pg_column_size(dynamic_attrs) AS dyn_size
FROM products
ORDER BY (pg_column_size(sku_attrs) + pg_column_size(dynamic_attrs)) DESC
LIMIT 10;