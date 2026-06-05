# 只恢复特定表
pg_restore -U postgres -h localhost -p 5432 -t orders -t customers -d techtrade_restore /backup/techtrade_20250604.dump

# 只恢复特定 schema 下的对象
pg_restore -U postgres -h localhost -p 5432 -n public -d techtrade_restore /backup/techtrade_20250604.dump