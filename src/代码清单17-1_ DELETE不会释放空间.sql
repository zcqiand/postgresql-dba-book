-- 反例：以为删除数据后表会变小
DELETE FROM orders WHERE created_at < '2025-01-01';
-- 删除了 50 万行，但磁盘空间没有减少！
-- 这些"已删除"的行变成了死元组（dead tuples），仍然占据磁盘空间

-- 查看死元组数量
SELECT relname, n_dead_tup
FROM pg_stat_user_tables
WHERE relname = 'orders';
-- 输出可能显示 n_dead_tup = 500000