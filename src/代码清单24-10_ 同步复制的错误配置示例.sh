# 错误：只有一个备节点，配置为同步复制
# postgresql.conf（主节点）
synchronous_standby_names = 'FIRST 1 (standby1)'
# 如果 standby1 宕机，主节点所有写入操作会阻塞！
# 客户端 INSERT/UPDATE/DELETE 全部卡住，直到 standby1 恢复