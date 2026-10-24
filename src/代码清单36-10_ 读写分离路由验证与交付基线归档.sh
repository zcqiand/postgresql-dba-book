# 备库可接读连接的前提（第 24 章）：hot_standby = on，两台备库均需先确认
# 环境分层：①-③ 需真实主备+HAProxy 环境，单机读者直接执行第 ④ 步，
#           路由三项待真实环境补验
# ① 路由分流验证：写端口应落在主库（f = 已恢复态），读端口应落在备库（t = 恢复中）
$ psql -h 10.0.0.11 -p 5432 -d lab_mgmt -c "SELECT pg_is_in_recovery();"
$ psql -h 127.0.0.1 -p 5433 -d lab_mgmt -c "SELECT pg_is_in_recovery();"
# ② 读端口只读验证：READ ONLY 事务里敢写就报错，证明这条链路守得住「只读」二字
$ psql -h 127.0.0.1 -p 5433 -d lab_mgmt -c "BEGIN READ ONLY; SELECT 1; COMMIT;"
# ③ 读连接归属：在备库上按 application_name 分组，读链路（经 PgBouncer lab_mgmt_ro
#    池放出来的）连接应集中出现在备库；在主库上执行同一句应看不到这批读连接
$ psql -h 10.0.0.12 -p 5432 -d lab_mgmt -c "SELECT application_name, state, count(*) FROM pg_stat_activity WHERE backend_type = 'client backend' GROUP BY 1, 2 ORDER BY 3 DESC;"
# ④ 三件套验收指标落盘归档（呼应第 33 章容量基线的 \o 惯例，单机可执行）。
#    注意：\o 只捕获 SQL 结果集，\! 的 shell 输出不会写进文件，
#    所以基线的时间戳与口径说明也用 SELECT 产出，保证四段全部落盘
$ psql -d lab_mgmt
\o delivery-baseline-lab-mgmt.txt
SELECT clock_timestamp() AS baseline_generated_at;
SELECT 'TPS/latency: pgbench -c 32 -j 8 -T 300 报告值（36-8 实测）' AS baseline_note;
SELECT pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes FROM pg_stat_replication;
SELECT count(*) AS total, current_setting('max_connections') AS max_conns FROM pg_stat_activity WHERE backend_type = 'client backend';
SELECT pg_is_in_recovery();
\o