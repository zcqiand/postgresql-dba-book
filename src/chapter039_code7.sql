-- 在主节点创建测试表
CREATE TABLE sync_test (id serial, value text);
INSERT INTO sync_test (value) VALUES ('sync test');

-- 在备节点验证数据已复制
\c - postgres
SELECT * FROM sync_test;