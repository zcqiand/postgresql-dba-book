-- 场景：怀疑 Hash Join 比 Nested Loop 更优，想对比验证

-- 步骤1：查看当前计划
EXPLAIN ANALYZE
SELECT o.order_id, c.customer_name
FROM orders o JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_time > '2025-01-01';
-- 当前计划：Nested Loop（cost=xxx）

-- 步骤2：禁用 Nested Loop，强制优化器选择其他策略
SET enable_nestloop = off;
EXPLAIN ANALYZE
SELECT o.order_id, c.customer_name
FROM orders o JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_time > '2025-01-01';
-- 新计划：Hash Join（cost=yyy）

-- 步骤3：对比两个计划的实际执行时间，找到更优方案
-- 确认 Hash Join 确实更优后，再去修复统计信息
-- 而不是在生产环境长期 SET enable_nestloop = off

-- 步骤4：恢复默认值
RESET enable_nestloop;