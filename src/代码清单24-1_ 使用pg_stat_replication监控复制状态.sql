-- 在主节点上执行：查看所有备节点的复制状态
SELECT
    pid,                          -- walsender 进程 ID
    usename,                      -- 复制连接用户
    application_name,             -- 备节点名称（primary_conninfo 中配置）
    client_addr,                  -- 备节点 IP 地址
    state,                        -- 复制状态：streaming 表示正常
    sync_state,                   -- 同步模式：async / sync / quorum
    sent_lsn,                     -- 主节点已发送的 LSN
    write_lsn,                    -- 备节点已写入 WAL 的 LSN
    flush_lsn,                    -- 备节点已刷盘的 LSN
    replay_lsn,                   -- 备节点已重放的 LSN
    -- 计算发送延迟（主节点当前 WAL 位置 - 已发送位置）
    pg_wal_lsn_diff(pg_current_wal_lsn(), sent_lsn) AS sent_lag_bytes,
    -- 计算重放延迟（主节点当前 WAL 位置 - 备节点已重放位置）
    pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes
FROM pg_stat_replication;