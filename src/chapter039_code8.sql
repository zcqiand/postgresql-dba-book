-- 备节点1（会话1）：停止备节点复制
SELECT pg_wal_replay_pause();
-- 注意：暂停后主节点事务会阻塞

-- 主节点（会话2）：执行插入会阻塞，直到超时或备节点恢复
INSERT INTO sync_test (value) VALUES ('this will block');
-- 等待约超时时间（默认 30s，由 synchronous_commit 决定）

-- 备节点1（会话1）：恢复复制
SELECT pg_wal_replay_resume();
-- 主节点插入会成功