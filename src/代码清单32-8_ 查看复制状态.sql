-- 步骤1：查看复制状态
SELECT
    application_name,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn,
    pg_wal_lsn_diff(sent_lsn, replay_lsn) AS replication_lag
FROM pg_stat_replication;

-- 步骤2：查看 WAL 发送进程状态
SELECT
    pid,
    usesysid,
    usename,
    application_name,
    client_addr,
    client_hostname,
    client_port,
    backend_xmin,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn,
    write_lag,
    flush_lag,
    replay_lag,
    sync_priority,
    sync_state
FROM pg_stat_replication;

-- 步骤3：查看复制槽状态（防止WAL被删除）
SELECT
    slot_name,
    slot_type,
    active,
    pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn) AS retained_lag
FROM pg_replication_slots;

-- 步骤4：检查备节点的 recovery.conf/standby.signal 文件是否存在
-- 如果文件丢失，备节点会退出恢复模式