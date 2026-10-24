-- 查看当前成本常量
SHOW random_page_cost;       -- 默认 4.0
SHOW effective_cache_size;    -- 默认 4GB

-- SSD 环境下调整 random_page_cost
ALTER SYSTEM SET random_page_cost = 1.1;
SELECT pg_reload_conf();

-- 调整 effective_cache_size（假设服务器 32GB 内存）
ALTER SYSTEM SET effective_cache_size = '24GB';
SELECT pg_reload_conf();