-- 查看 maintenance_work_mem
SHOW maintenance_work_mem;

-- 查看当前正在执行的维护操作
SELECT pid, query, state
FROM pg_stat_activity
WHERE state IN ('active') AND query LIKE '%VACUUM%' OR query LIKE '%CREATE INDEX%';