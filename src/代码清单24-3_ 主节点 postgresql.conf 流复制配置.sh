# 主节点配置（postgresql.conf 或通过 ALTER SYSTEM SET）
# 1. WAL 级别必须设为 replica（支持流复制）
ALTER SYSTEM SET wal_level = replica;

# 2. 最大 WAL 发送进程数（根据备节点数量设置）
ALTER SYSTEM SET max_wal_senders = 10;

# 3. 保留足够的 WAL 防止备节点追赶时被删除
# 注意：这个值是保底的 WAL 保留量，不是上限
# 如果备节点断开太久，即使设了这个值也可能不够——需要复制槽
ALTER SYSTEM SET wal_keep_size = '256MB';

# 4. 允许备节点连接（hot standby）
ALTER SYSTEM SET hot_standby = on;

# 5. 重新加载配置
SELECT pg_reload_conf();