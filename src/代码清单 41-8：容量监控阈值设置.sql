
-- 容量监控关键指标阈值（适用于金融系统）
-- 建议使用 Prometheus + Grafana 监控

-- 1. 存储空间预警
-- 阈值：磁盘使用 > 70% 预警，> 85% 告警
SELECT 
    df.device,
    df.mountpoint,
    df.size AS total_bytes,
    df.avail AS free_bytes,
    ROUND((df.size - df.avail) * 100.0 / df.size, 1) AS used_pct
FROM pg_catalog.pg_settings s
CROSS JOIN LATERAL (
    SELECT * FROM pg_catalog.pg_disk_usage()
) df
WHERE s.name = 'data_directory';

-- 2. 连接数预警
-- 阈值：当前连接 > 200 预警，> 280 告警
SELECT 
    count(*) AS current_connections,
    (SELECT setting FROM pg_settings WHERE name = 'max_connections')::int AS max_conn
FROM pg_stat_activity;

-- 3. 事务日志增长预警
-- 阈值：WAL 产生速度 > 1 GB/小时 需要关注
SELECT 
    pg_wal_lsn_diff(pg_current_wal_lsn(), '0/0')::bigint AS wal_bytes,
    date_trunc('hour', now()) AS hour;