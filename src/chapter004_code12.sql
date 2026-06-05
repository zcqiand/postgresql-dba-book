-- 查看表所在的表空间
SELECT schemaname, tablename, tablespace
FROM pg_tables
WHERE tablename = 'users';