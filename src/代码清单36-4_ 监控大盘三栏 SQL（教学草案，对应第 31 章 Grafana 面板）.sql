-- 教学草案：非仓内迁移。三段分别对应 Grafana 大盘的三个面板（第 31 章监控栈）。

-- 大盘第 1 栏：慢查询——总耗时 Top 10，只留均值超过 100ms 的；
-- 均值不高但调用巨量的语句不在本栏，看总量请按 total_exec_time 全量排序
SELECT left(query, 80) AS query_head, calls, rows,
       round(mean_exec_time::numeric, 1) AS mean_ms,
       round(total_exec_time::numeric, 0) AS total_ms
FROM pg_stat_statements
WHERE mean_exec_time > 100
ORDER BY total_exec_time DESC
LIMIT 10;

-- 大盘第 2 栏：复制延迟——LSN 差换算成字节（须在主库执行）
SELECT application_name,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes,
       replay_lag
FROM pg_stat_replication;

-- 大盘第 3 栏：连接池饱和度——state 计数 + active 占比
SELECT count(*) AS total,
       count(*) FILTER (WHERE state = 'active') AS active,
       round(100.0 * count(*) FILTER (WHERE state = 'active') / count(*), 1) AS active_pct
FROM pg_stat_activity
WHERE backend_type = 'client backend';