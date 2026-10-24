# 监控 CPU 和内存使用
top -b -n 1 | head -20

# 监控 swap 使用（避免 shared_buffers 设得过大）
vmstat 1 5
cat /proc/meminfo | grep -E "SwapTotal|SwapFree|Buffers|Cached"

# 监控 I/O 等待
iostat -x 1 5

# 监控 PostgreSQL 进程
ps aux | grep postgres | head -10