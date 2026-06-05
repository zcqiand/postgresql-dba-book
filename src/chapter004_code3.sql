-- PostgreSQL 无法直接这样访问：
SELECT * FROM other_database.public.users;  -- 错误！

-- 需要使用 dblink 或 fdw
CREATE EXTENSION dblink;
SELECT * FROM dblink('dbname=other_db', 'SELECT * FROM users') AS t(id int, name text);