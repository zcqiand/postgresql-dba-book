-- 创建监控视图：跨DC复制状态
CREATE VIEW cross_dc_replication_status AS
SELECT 
    a.client_addr,
    a.application_name,
    a.state,
    a.sent_lsn,
    a.write_lsn,
    a.flush_lsn,
    a.replay_lsn,
    pg_wal_lsn_diff(a.sent_lsn, a.replay_lsn) AS replication_lag_bytes,
    CASE 
        WHEN a.sync_state = 'sync' THEN '同步'
        WHEN a.sync_state = 'quorum' THEN 'Quorum同步'
        WHEN a.sync_state = 'potential' THEN '潜在同步'
        ELSE '异步'
    END AS replication_mode,
    b.recovery_min_apply_delay
FROM pg_stat_replication a
LEFT JOIN pg_settings b ON b.name = 'recovery_min_apply_delay';

-- 查看结果
SELECT * FROM cross_dc_replication_status;