# 使用 4 个并行任务恢复
pg_restore -U postgres -h localhost -p 5432 -j 4 -d techtrade_restore /backup/techtrade_20250604.dump

# 建议的并行数 = CPU 核心数（但不要超过 8）