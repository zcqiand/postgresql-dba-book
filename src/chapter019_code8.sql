-- 场景：一张只有 200 行的配置表
EXPLAIN ANALYZE
SELECT * FROM system_config WHERE config_key = 'max_connections';

-- 输出可能是：
--  Seq Scan on system_config (cost=0.00..5.50 rows=1 width=80)
--                          (actual time=0.005..0.008 rows=1 loops=1)
--  Execution Time: 0.035 ms