-- MySQL 连接后直接指定数据库
USE mydb;  -- 直接进入某个数据库
SHOW TABLES;  -- 看到的是 mydb 下的所有表

-- PostgreSQL 连接后可以访问多个 Schema 的对象
-- 通过设置 search_path 或使用 Schema 前缀
SET search_path TO schema_a, schema_b;