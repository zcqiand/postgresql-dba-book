\c lab_mgmt
-- pg_stat_statements 在第 30 章已启用；统计自扩展加载起持续累积，
-- 新装的库要先积累一段业务负载，这里的数字才有盘点意义
-- Top 5 只看涉及本系统核心表的 SELECT：样品列表（M03.F03.I01）、
-- 检测任务接口背后的 test_records（M03.F03.I06）、接样单与参数码表
SELECT query, calls, rows,
       round(mean_exec_time::numeric, 2) AS mean_ms,
       round(total_exec_time::numeric, 1) AS total_ms
FROM pg_stat_statements
WHERE query ~* 'samples|test_records|sample_receipts|inspection_'
  AND query ~* '^\s*SELECT'
ORDER BY total_exec_time DESC
LIMIT 5;

-- 连接现状：读写分离动手前先记下连接底数，
-- 部署 PgBouncer 之后回来看这张分组，压缩效果一目了然
SELECT application_name, state, count(*) AS conns
FROM pg_stat_activity
WHERE backend_type = 'client backend'
GROUP BY application_name, state
ORDER BY conns DESC;