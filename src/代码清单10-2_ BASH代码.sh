# 创建测试数据库（如果不存在）
psql -c "CREATE DATABASE pgbench_test;"

# 初始化 pgbench 数据（scale factor 100 ≈ 10GB 数据）
pgbench -i -s 100 pgbench_test


**运行基准测试**：