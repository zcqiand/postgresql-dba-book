-- 设置锁等待超时
SET lock_timeout = '2s';

-- 设置idle_in_transaction超时
SET idle_in_transaction_session_timeout = '10min';

-- 创建适当索引减少锁持有时间
CREATE INDEX CONCURRENTLY idx_orders_user_id ON orders(user_id) WHERE status = 'pending';