-- 反例：UNION（隐含 DISTINCT，需要排序去重）
SELECT product_id, name FROM products WHERE status = 'active'
UNION
SELECT product_id, name FROM products_archive WHERE status = 'active';

-- 正例：如果确定两个查询结果不重复，使用 UNION ALL（跳过去重）
SELECT product_id, name FROM products WHERE status = 'active'
UNION ALL
SELECT product_id, name FROM products_archive WHERE status = 'active';