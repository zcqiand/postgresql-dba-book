-- 在主节点插入测试数据
CREATE TABLE replication_test (id serial PRIMARY KEY, msg text, created_at timestamp default now());
INSERT INTO replication_test (msg) VALUES ('hello from primary');

-- 在备节点查询（备节点是只读的）
SELECT * FROM replication_test;
-- 应能看到刚才插入的记录