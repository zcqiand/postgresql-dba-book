-- 主节点：创建测试表并插入数据
CREATE TABLE delay_test (id serial, created_at timestamptz default now());
INSERT INTO delay_test (id) VALUES (generate_series(1, 100));

-- 备节点：立即查询（数据还未应用）
SELECT count(*) FROM delay_test;  -- 返回0

-- 等待10分钟后
SELECT count(*) FROM delay_test;  -- 返回100