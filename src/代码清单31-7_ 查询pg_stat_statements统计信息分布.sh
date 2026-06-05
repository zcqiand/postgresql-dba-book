# 查看查询执行时间的分布（直接在数据库侧分析）
SELECT
    percentile_cont(0.50) WITHIN GROUP (ORDER BY mean_exec_time) as p50,
    percentile_cont(0.90) WITHIN GROUP (ORDER BY mean_exec_time) as p90,
    percentile_cont(0.99) WITHIN GROUP (ORDER BY mean_exec_time) as p99,
    count(*) as total_queries
FROM pg_stat_statements
WHERE mean_exec_time > 0;