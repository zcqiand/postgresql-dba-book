-- 删除模式（必须先删除模式内的所有对象）
DROP SCHEMA orders CASCADE;

-- 删除数据库（必须先断开所有连接）
DROP DATABASE techtrade;
-- 或者使用 pgAdmin 工具断开连接后再删除