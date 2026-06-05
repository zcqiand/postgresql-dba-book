-- 在异地备节点执行

-- 1. 配置延迟复制（延迟10分钟）
ALTER SYSTEM SET recovery_min_apply_delay = '10min';
SELECT pg_reload_conf();

-- 2. 验证延迟状态
SELECT 
    slot_name, 
    active, 
    restart_lsn,
    pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn) AS retained_wal_bytes
FROM pg_replication_slots;

-- 3. 测试延迟效果
-- 主节点：插入测试数据
CREATE TABLE dr_delay_test (id serial, created_at timestamptz default now());
INSERT INTO dr_delay_test (id) VALUES (generate_series(1, 1000));

-- 异地延迟备节点：立即查询
SELECT count(*) FROM dr_delay_test;  -- 应返回0

-- 等待10分钟后再次查询
SELECT count(*) FROM dr_delay_test;  -- 应返回1000