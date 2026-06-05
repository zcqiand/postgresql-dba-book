-- 查询2024年1月订单，执行计划应只扫描 orders_2024_01 分区
EXPLAIN SELECT * FROM orders
WHERE created_at >= '2024-01-01' AND created_at < '2024-02-01';

-- 不带分区键的查询，全表扫描所有分区
EXPLAIN SELECT * FROM orders WHERE status = 'completed';