   -- 错误：品牌在 JSONB 里，聚合需要全表扫描
   SELECT
       extra_attributes->>'brand' AS brand,
       AVG(price) AS avg_price
   FROM products
   GROUP BY extra_attributes->>'brand'

   -- 正确：品牌作为列，可以使用索引
   SELECT brand, AVG(price) AS avg_price
   FROM products
   GROUP BY brand