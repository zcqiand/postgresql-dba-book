-- 查看 TechTrade 订单表的查询计划
EXPLAIN
SELECT order_id, customer_id, total_amount
FROM orders
WHERE status = 'shipped'
  AND created_at >= '2025-06-01';

-- 典型输出：
--                          QUERY PLAN
-- ----------------------------------------------------------
--  Seq Scan on orders  (cost=0.00..15420.00 rows=1200 width=20)
--    Filter: ((status = 'shipped'::text) AND (created_at >= '2025-06-01'::date))
-- (2 rows)
--
-- 解读：
-- 1. Seq Scan：没有索引命中，全表扫描
-- 2. cost=0.00..15420.00：启动成本0，总成本15420（相对值）
-- 3. rows=1200：优化器估算返回1200行
-- 4. width=20：每行平均宽度约20字节
-- 5. Filter：扫描时应用的两个过滤条件