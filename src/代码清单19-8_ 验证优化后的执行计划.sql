-- 再次执行 EXPLAIN ANALYZE
EXPLAIN ANALYZE
SELECT p.product_id, p.name, p.price, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.name ILIKE '%手机%'
  AND p.status = 'active'
ORDER BY p.price ASC
LIMIT 20;

-- 优化后典型输出：
--  Limit  (cost=120.50..135.80 rows=20 width=80)
--        (actual time=8.234..12.567 rows=20 loops=1)
--    ->  Nested Loop  (cost=120.50..8500.00 rows=3500 width=80)
--                    (actual time=8.234..12.543 rows=20 loops=1)
--          ->  Sort  (cost=120.22..128.97 rows=3500 width=60)
--                  (actual time=8.210..8.350 rows=20 loops=1)
--                Sort Key: p.price
--                ->  Bitmap Heap Scan on products p
--                    (cost=20.00..115.50 rows=3500 width=60)
--                    (actual time=2.100..5.800 rows=3200 loops=1)
--                      Recheck Cond: ((name ~~* '%手机%'::text)
--                                     AND (status = 'active'::text))
--                      ->  Bitmap Index Scan on idx_products_name_trgm
--                          (cost=0.00..19.12 rows=3500 width=0)
--                          (actual time=1.800..1.800 rows=3200 loops=1)
--                                Index Cond: (name ~~* '%手机%'::text)
--          ->  Index Scan using categories_pkey on categories c
--              (cost=0.28..0.30 rows=1 width=20)
--              (actual time=0.002..0.004 rows=1 loops=20)
--  Planning Time: 0.210 ms
--  Execution Time: 12.890 ms
--
-- 优化效果对比：
-- 优化前：3120 ms → 优化后：12.89 ms（提升约 240 倍）
-- Seq Scan → Bitmap Index Scan（命中 trgm 索引）
-- Nested Loop 内表执行次数：50000 → 20（LIMIT 生效）