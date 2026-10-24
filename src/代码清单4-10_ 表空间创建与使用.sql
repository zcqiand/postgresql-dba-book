-- 创建表空间
CREATE TABLESPACE fast_storage LOCATION '/data/fast';
CREATE TABLESPACE slow_storage LOCATION '/data/slow';

-- 在特定表空间创建表
CREATE TABLE orders.archived_orders (
    id SERIAL,
    data JSONB
) TABLESPACE slow_storage;

-- 查看表空间
SELECT tablename, spcname FROM pg_tablespaces;