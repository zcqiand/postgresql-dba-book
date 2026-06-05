-- PostgreSQL 中，同一个实例下的多个数据库完全隔离
-- 数据库 A 无法直接访问数据库 B 的对象

-- 但在同一数据库内，可以创建多个 Schema 进行逻辑分组
CREATE SCHEMA orders;
CREATE SCHEMA inventory;

-- 表可以放在特定 Schema 下
CREATE TABLE orders.users (...);     -- orders Schema 下的 users 表
CREATE TABLE inventory.users (...);  -- inventory Schema 下的 users 表