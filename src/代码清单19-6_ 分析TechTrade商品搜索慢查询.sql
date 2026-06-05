-- TechTrade 商品搜索查询（用户反馈慢的语句）
EXPLAIN ANALYZE
SELECT p.product_id, p.name, p.price, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.name ILIKE '%手机%'
  AND p.status = 'active'
ORDER BY p.price ASC
LIMIT 20;

-- 典型输出：
--  Limit  (cost=0.00..8950.30 rows=20 width=80)
--        (actual time=0.025..3120.456 rows=20 loops=1)
--    ->  Nested Loop  (cost=0.00..45230.00 rows=100 width=80)
--                    (actual time=0.025..3120.432 rows=20 loops=1)
--          ->  Seq Scan on products p  (cost=0.00..35000.00 rows=50000 width=60)
--                                    (actual time=0.010..2850.123 rows=50000 loops=1)
--                Filter: ((name ~~* '%手机%'::text) AND (status = 'active'::text))
--                Rows Removed by Filter: 50000
--          ->  Index Scan using categories_pkey on categories c
--              (cost=0.28..0.30 rows=1 width=20)
--              (actual time=0.003..0.005 rows=1 loops=50000)
--  Planning Time: 0.145 ms
--  Execution Time: 3120.789 ms
--
-- 关键发现：
-- 1. Seq Scan on products：全表扫描 10 万行产品
-- 2. ILIKE '%手机%' 模糊查询无法用 B-tree 索引加速
-- 3. Nested Loop 内表被执行了 50000 次（loops=50000）
-- 4. 总耗时 3120ms