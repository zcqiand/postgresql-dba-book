   -- 错误：价格存在 JSONB 里，按价格排序会很慢
   WHERE extra_attributes->>'price' < 1000
   ORDER BY extra_attributes->>'price'

   -- 正确：价格作为列，可以高效排序
   WHERE price < 1000
   ORDER BY price