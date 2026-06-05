-- 查看当前 search_path
SHOW search_path;
-- 典型值："$user", public

-- 设置 search_path
SET search_path TO orders, inventory, public;

-- 当前 session 的 search_path
SELECT current_schema();  -- 返回当前默认 Schema