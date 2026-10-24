# 在 Linux 上查看可用内存
free -h

# 假设系统有 32GB 内存，留给 PostgreSQL 的约 28GB
# shared_buffers 建议值：28GB × 25% = 7GB（实际可设为 6-8GB）