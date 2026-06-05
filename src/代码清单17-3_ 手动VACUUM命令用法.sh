# 基本用法：清理单表死元组，更新FSM和VM
# 注意：不会回收磁盘空间给操作系统，但会更新空闲空间映射（FSM）
VACUUM orders;

# 并行清理（PG 13+）：加速大表清理
# parallel_workers 控制并行度
VACUUM (PARALLEL 4) orders;

# 清理并更新统计信息
VACUUM ANALYZE orders;

# 查看清理过程的详细信息
VACUUM VERBOSE orders;