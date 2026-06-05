-- 场景：DBA 误执行了 DROP TABLE
-- 备节点：暂停复制，保持当前状态
SELECT pg_wal_replay_pause();

-- 主节点：DROP TABLE
DROP TABLE sensitive_data;

-- 备节点：此时 sensitive_data 还在！
-- 备节点：以只读方式连接，确认数据完整
SELECT * FROM sensitive_data;  -- 数据完整

-- 备节点：将数据导出
\copy sensitive_data TO '/tmp/sensitive_data_backup.csv' WITH CSV HEADER

-- 然后在主节点重建表并导入数据