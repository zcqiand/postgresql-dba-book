-- 查看 orders 表各列的统计信息
SELECT attname AS 列名,
       null_frac AS 空值比例,
       avg_width AS 平均宽度,
       n_distinct AS 不同值占比,
       correlation AS 物理排序相关性
FROM pg_stats
WHERE tablename = 'orders'
ORDER BY attname;