# 运行 TPC-B 类型的基准测试（50 个并发客户端，5 分钟）
pgbench -c 50 -j 4 -T 300 pgbench_test

# 运行只读测试（模拟 OLTP 读取场景）
pgbench -c 50 -j 4 -T 300 -S pgbench_test

# 参数说明：
# -c: 并发客户端数
# -j: 并行 worker 数
# -T: 测试持续时间（秒）
# -S: 只读模式