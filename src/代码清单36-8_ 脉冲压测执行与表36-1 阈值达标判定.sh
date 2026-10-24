# 开跑 36-6 建好的脚本，目标库就是 36-7 备好的 lab_mgmt_load：
# 参数与脚本一字不改，两轮结果才可比。
# 参数口径：-c 32（32 个客户端）、-j 8（8 个工作线程）、
#           -T 300（压 300 秒）、-P 60（每 60 秒打一行进度）
$ pgbench -c 32 -j 8 -T 300 -P 60 -M prepared -f receipt_pulse.sql lab_mgmt_load
# 达标判定口径（对照表36-1）：
#   达标 = pgbench 报告的 latency average（本章的 P95 观测近似口径）低于表36-1
#          对应阈值行，且 number of failed transactions 为 0；
#   慢查询零增量 = 压测前后「mean_exec_time > 100ms 的语句条数」不增加。
$ psql -d lab_mgmt_load
SELECT left(query, 60) AS query_head, calls,
       round(mean_exec_time::numeric, 2) AS mean_ms
FROM pg_stat_statements
WHERE query ~* 'INSERT INTO samples|FROM samples'
ORDER BY total_exec_time DESC
LIMIT 5;