-- 反例：生产环境直接建索引（阻塞写入）
-- CREATE INDEX idx_orders_customer ON orders(customer_id);
-- 后果：所有 INSERT/UPDATE/DELETE 被阻塞，直到索引构建完成

-- 正例：并发建索引（不阻塞写入）
CREATE INDEX CONCURRENTLY idx_orders_customer ON orders(customer_id);
-- 注意：耗时比普通 CREATE INDEX 更长（需要扫描表两次）
-- 但在构建过程中不阻塞任何读写操作