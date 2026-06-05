-- 查询 province='广东' AND city='深圳' 的订单

-- 【无扩展统计】优化器独立计算选择率：100万 × 0.005 × 0.2 = 1000 行
EXPLAIN ANALYZE
SELECT * FROM orders
WHERE province = '广东' AND city = '深圳';
-- 输出：rows=1000（低估，实际 1800）

-- 【创建 dependencies 扩展统计后】优化器基于条件依赖重新计算
EXPLAIN ANALYZE
SELECT * FROM orders
WHERE province = '广东' AND city = '深圳';
-- 输出：rows=1795（接近实际值 1800）