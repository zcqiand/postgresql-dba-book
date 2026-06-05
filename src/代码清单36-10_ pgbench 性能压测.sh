# 压测前准备：关闭 autovacuum（否则影响压测结果）
sudo -u postgres psql -c "ALTER SYSTEM SET autovacuum = off;"
sudo -u postgres psql -c "SELECT pg_reload_conf();"

# 初始化 pgbench 测试数据库
sudo -u postgres pgbench -i -s 10 techtrade

# 执行压测（8并发，60秒）
sudo -u postgres pgbench -c 8 -j 4 -T 60 techtrade

# 压测结果解读示例：
# transaction type: TPC-B (sort of)
# scaling factor: 10
# query mode: simple
# duration: 60 s
# number of clients: 8
# number of threads: 4
# latency average = 12.345 ms
# latency 95th percentile = 45.678 ms
# TPS = 647.123 (including connections establishing)
# TPS (excluding connections establishing) = 651.987

# 压测后重新开启 autovacuum
sudo -u postgres psql -c "ALTER SYSTEM SET autovacuum = on;"
sudo -u postgres psql -c "SELECT pg_reload_conf();"