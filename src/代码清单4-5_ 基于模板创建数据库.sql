-- 基于模板创建数据库
CREATE DATABASE techtrade_dev TEMPLATE template0;

-- 如果需要修改 template1 的默认设置（比如添加扩展）
CREATE EXTENSION IF NOT EXISTS "uuid-ossp" FROM SCHEMA public;
-- 这个扩展会被加入到 template1 中，后续新数据库都会包含此扩展