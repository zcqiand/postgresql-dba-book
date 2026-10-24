-- 异步模式（默认）：不需要额外配置
-- 只需确保备节点的 primary_conninfo 中不指定 application_name
-- 或主节点不配置 synchronous_standby_names

-- 同步模式：在主节点配置
ALTER SYSTEM SET synchronous_standby_names = 'FIRST 1 (standby1)';
-- standby1 是备节点 primary_conninfo 中 application_name 的值
SELECT pg_reload_conf();

-- Quorum 模式：至少 2 个备节点确认
ALTER SYSTEM SET synchronous_standby_names = 'ANY 2 (standby1, standby2, standby3)';
SELECT pg_reload_conf();