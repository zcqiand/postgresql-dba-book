-- 查看表级锁的冲突矩阵
SELECT
    l.locktype,
    c.relname,
    l.mode,
    l.granted,
    l.fastpath
FROM pg_locks l
LEFT JOIN pg_class c ON l.relation = c.oid
WHERE l.locktype = 'relation'
AND c.relname IS NOT NULL
ORDER BY c.relname, l.mode;