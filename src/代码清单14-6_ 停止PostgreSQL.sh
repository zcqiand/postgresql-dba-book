# 1. 启动 PostgreSQL 并配置 WAL 归档
psql -c "SHOW archive_mode;"  # 确认归档已启用

# 2. 创建测试数据库
psql -c "CREATE DATABASE pitr_test;"
psql -d pitr_test -c "CREATE TABLE test_data (id SERIAL, data TEXT);"

# 3. 插入测试数据
psql -d pitr_test -c "INSERT INTO test_data (data) SELECT 'record_' || generate_series(1, 100);"

# 4. 执行一次基准备份
pg_basebackup -h localhost -U postgres -D /var/lib/postgresql/backup/base -P -Xs -R