-- 查看正在等待锁的会话及其等待的锁类型
SELECT l.locktype AS 锁类型,
       l.database::regclass AS 数据库,
       l.relation::regclass AS 对象,
       l.mode AS 锁模式,
       l.granted AS 是否已获取,
       a.pid AS 进程ID,
       a.query AS 当前查询,
       a.wait_event_type AS 等待事件类型,
       a.wait_event AS 等待事件,
       now() - a.query_start AS 等待时长
FROM pg_locks l
JOIN pg_stat_activity a ON l.pid = a.pid
WHERE NOT l.granted  -- 只看没拿到锁的（正在等待的）
ORDER BY a.query_start;