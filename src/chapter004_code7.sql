-- 在 public schema 创建表（默认行为）
CREATE TABLE users (id SERIAL, name TEXT);
-- 等同于
CREATE TABLE public.users (id SERIAL, name TEXT);

-- 但在 MySQL 中，表直接创建在 Database 下，没有 Schema 这一层