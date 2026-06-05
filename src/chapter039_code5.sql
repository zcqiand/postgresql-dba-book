-- 在主节点执行
SELECT pid, usesysid, usename, application_name, client_addr, state, sent_lsn, write_lsn, flush_lsn, replay_lsn 
FROM pg_stat_replication;

-- 查看备节点延迟（备节点执行）
SELECT client_addr, state, 
       pg_wal_lsn_diff(sent_lsn, replay_lsn) AS replication_delay_bytes,
       now() - pg_last_xact_replay_time() AS replication_delay_time
FROM pg_stat_wal_receiver;