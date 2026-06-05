-- 在主节点创建物理复制槽
SELECT pg_create_physical_replication_slot('techtrade_standby1');

-- 配置备节点使用复制槽（在备节点的 postgresql.auto.conf 中添加）
-- primary_conninfo 中增加 slot_name 参数：
-- primary_conninfo = 'host=192.168.1.10 port=5432 user=replicator
--                     password=TechTrade_Replication_2026
--                     application_name=standby1
--                     slot_name=techtrade_standby1'

-- 监控复制槽状态
SELECT slot_name, slot_type, active, restart_lsn,
       pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn) AS retained_wal_bytes
FROM pg_replication_slots;
-- active = f 表示备节点未连接，WAL 正在堆积！
-- retained_wal_bytes 是堆积的 WAL 量，需要关注