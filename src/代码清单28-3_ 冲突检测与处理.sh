# 逻辑复制冲突的典型场景及处理方式

# 1. 查看订阅状态和错误
SELECT subname, relid, lasterror FROM pg_stat_subscription;
SELECT * FROM pg_subscription_rel;

# 2. 典型冲突场景及解决
-- 场景A：主键冲突（同一主键在备库已存在，数据不同）
-- 解决策略：备库端 DELETE 后重启复制，或重置订阅

-- 场景B：约束违反（唯一键/外键冲突）
-- 解决策略：人工介入处理冲突行

-- 场景C：备库有额外行（主库没有 DELETE 传播到备库）
-- 解决策略：手动清理备库多余行或重建订阅

# 3. 订阅故障恢复
-- 方法A：跳过错误事务
SELECT pg_replication_origin_advance('pg_sub_oid'::regclass, lsn);

-- 方法B：重新同步特定表
ALTER SUBSCRIPTION orders_sub SET (origin = 'none');
DROP TABLE orders;
ALTER SUBSCRIPTION orders_sub REFRESH PUBLICATION WITH (copy_data = true);

-- 方法C：完全重建订阅
DROP SUBSCRIPTION orders_sub;
CREATE SUBSCRIPTION orders_sub CONNECTION '...' PUBLICATION orders_pub WITH (copy_data = true);