-- 场景：TechTrade 的订单表，查询某省某市的订单
-- province 和 city 存在函数依赖：知道了 province，city 的范围就缩小了

-- 步骤1：创建函数依赖统计
CREATE STATISTICS orders_province_city (dependencies)
ON province, city FROM orders;

-- 步骤2：创建多列 MCV 统计（同时可创建 ndistinct）
CREATE STATISTICS orders_region_stats (ndistinct, mcv)
ON province, city, district FROM orders;

-- 步骤3：手动 ANALYZE 触发扩展统计信息收集
ANALYZE orders;

-- 步骤4：查看扩展统计信息是否生效
SELECT stxname AS 统计名称,
       stxkind AS 类型,
       stxndistinct AS 不同值统计,
       stxdependencies AS 函数依赖
FROM pg_statistic_ext
WHERE stxrelid = 'orders'::regclass;