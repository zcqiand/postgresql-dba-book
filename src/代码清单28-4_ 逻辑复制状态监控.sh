# 监控逻辑复制健康状态

# 1. 查看所有订阅状态
SELECT
    subname,
    subenabled,
    subconninfo,
    subpublications
FROM pg_subscription;

# 2. 查看复制进度
SELECT
    application_name,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication
WHERE application_name LIKE '%subscription%';

# 3. 查看 WAL 保留（Slot 机制防止 WAL 堆积）
SELECT
    slot_name,
    plugin,
    slot_type,
    datname,
    pg_size_pretty(pg_wal_lsn_diff(pg_current_wal_lsn(), confirmed_flush_lsn)) AS pending_wal_size
FROM pg_replication_slots
WHERE slot_type = 'logical';

# 4. 监控延迟（备库端）
SELECT
    subscription_name,
    relation_id,
    last_msg_target_lsn,
    last_msg_source_lsn,
    pg_wal_lsn_diff(last_msg_target_lsn, last_msg_source_lsn) AS lag_bytes
FROM pg_stat_subscription_internal();

# 5. WAL 生成速率监控（主库端）
SELECT
    slot_name,
    pg_wal_lsn_diff(pg_current_wal_lsn(), confirmed_flush_lsn) AS pending_bytes
FROM pg_replication_slots
WHERE slot_type = 'logical';