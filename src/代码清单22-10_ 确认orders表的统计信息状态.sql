-- 检查统计信息最后更新时间
SELECT last_analyze, last_autoanalyze,
       n_live_tup AS 活跃行数, relpages AS 数据页数
FROM pg_stat_user_tables
WHERE relname = 'orders';

-- 输出：last_analyze=2025-10-15, n_live_tup=500000（实际已 250 万）
-- 确认统计信息过期