-- 方式1：分析整张表的所有列
ANALYZE orders;

-- 方式2：只分析特定列（适合只改了某列数据的场景，速度更快）
ANALYZE orders (customer_id, order_time);

-- 方式3：调整采样精度（默认 statistics_target = 100）
-- 先调大某列的采样精度
ALTER TABLE orders ALTER COLUMN customer_id SET STATISTICS 500;
ANALYZE orders (customer_id);
-- statistics_target 越大，统计信息越精确，但 ANALYZE 耗时越长
-- 取值范围 0-10000，默认 100