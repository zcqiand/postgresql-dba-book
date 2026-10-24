-- MySQL
SELECT * FROM database_name.table_name;  -- 直接跨库

-- PostgreSQL
SELECT * FROM schema_name.table_name;  -- 同库内跨 Schema
-- 或者使用 dblink 进行跨数据库访问