-- 步骤1：先更新基础统计信息
ANALYZE orders;
ANALYZE products;

-- 步骤2：对 orders 表的 order_time 列提高采样精度
ALTER TABLE orders ALTER COLUMN order_time SET STATISTICS 500;
ANALYZE orders (order_time);

-- 步骤3：为 product_id 和 order_time 创建函数依赖统计
-- （同一产品的订单时间分布不均匀——热销品集中在促销期）
CREATE STATISTICS IF NOT EXISTS orders_product_time (dependencies)
ON product_id, order_time FROM orders;

-- 手动触发扩展统计信息收集
ANALYZE orders;