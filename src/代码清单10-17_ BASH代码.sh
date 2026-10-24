# 调参前测试
pgbench -c 20 -j 4 -T 60 pgbench_test | tee before_tuning.log

# 调整参数后测试
# （执行 ALTER SYSTEM SET ...）

# 调参后测试
pgbench -c 20 -j 4 -T 60 pgbench_test | tee after_tuning.log

# 对比 TPS（每秒事务数）
grep "tps" before_tuning.log after_tuning.log