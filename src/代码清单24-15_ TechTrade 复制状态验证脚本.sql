-- 在主节点执行：完整的复制健康检查

-- 1. 检查备节点连接状态
SELECT pid, application_name, client_addr,
       state, sync_state,
       sent_lsn, write_lsn, flush_lsn, replay_lsn
FROM pg_stat_replication;

-- 2. 计算复制延迟（字节和时间）
SELECT
    client_addr,
    application_name,
    state,
    -- 发送延迟（字节）
    pg_wal_lsn_diff(pg_current_wal_lsn(), sent_lsn) AS sent_lag_bytes,
    -- 写入延迟（字节）
    pg_wal_lsn_diff(pg_current_wal_lsn(), write_lsn) AS write_lag_bytes,
    -- 重放延迟（字节）
    pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes,
    -- 重放延迟（时间）
    replay_lag
FROM pg_stat_replication;

-- 3. 验证数据同步（在主节点写入，在备节点查询）
-- 主节点：
INSERT INTO replication_test (msg) VALUES ('TechTrade replication test');

-- 在备节点查询（通过另一个终端连接备节点）
-- SELECT * FROM replication_test ORDER BY id DESC LIMIT 1;
-- 应能看到刚插入的记录