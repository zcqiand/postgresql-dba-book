-- 查看当前 work_mem
SHOW work_mem;

-- 查看当前连接数和最大连接数
SHOW max_connections;
SELECT count(*) FROM pg_stat_activity;

-- 估算 OLTP 系统 work_mem 总消耗
-- 假设：max_connections=200, work_mem=64MB, 峰值并发 50 连接
-- 50 × 64MB = 3.2GB（可接受）