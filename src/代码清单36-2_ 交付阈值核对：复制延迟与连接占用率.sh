$ psql -d lab_mgmt
-- 复制延迟必须在主库执行：pg_stat_replication 只在主库上有行，
-- 在备库上查永远为空，这是新手最常见的定位错误。
-- 字节差与时间 lag 一起看：字节差反映积压量，write/flush/replay lag 反映追平速度
SELECT application_name,
       write_lag, flush_lag, replay_lag,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes
FROM pg_stat_replication;

-- 连接占用率：当前连接数占 max_connections 的百分比。
-- 表36-1 口径：占用率超 80% 即进入风险区，先扩 PgBouncer 池再谈加机器
SELECT count(*) AS current_conns,
       current_setting('max_connections') AS max_conns,
       round(100.0 * count(*) / current_setting('max_connections')::numeric, 1) AS used_pct
FROM pg_stat_activity
WHERE backend_type = 'client backend';

-- PgBouncer 池饱和度不在 PG 里看：连它的 admin 库一行即得（不展开）
-- psql -p 6432 -d pgbouncer -c 'SHOW POOLS;'