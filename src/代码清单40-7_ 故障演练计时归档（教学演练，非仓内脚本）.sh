# 归档口径沿 37-8：\o 只捕 SQL 结果集，shell 计时写进同一份报告的手工段
$ psql -d identity_saas
\o load_drill_report.txt
SELECT clock_timestamp() AS report_generated_at;
SELECT 'TPS/p95/错误率：见 pgbench 汇总；RTO/RPO：见 failover_drill.txt 与 37-7 对账' AS summary_note;
\o
# 报告三件套归档：menus_load.sql、压测汇总输出、failover_drill.txt