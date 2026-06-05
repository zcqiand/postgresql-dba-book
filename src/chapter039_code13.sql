-- 复制延迟（主节点）
SELECT application_name, client_addr, state,
    pg_wal_lsn_diff(sent_lsn, replay_lsn) AS total_lag_bytes
FROM pg_stat_replication;

-- 备节点重放延迟（备节点）
SELECT slot_name, restart_lsn,
    pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn) AS retained_bytes
FROM pg_replication_slots;