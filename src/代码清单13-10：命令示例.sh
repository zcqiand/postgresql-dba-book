# 每日凌晨 2:00 执行 pg_basebackup 物理备份
0 2 * * * pg_basebackup -U postgres -h localhost -p 5432 -D /backup/base/$(date +%%Y%%m%%d) -Ft -z -P

# 每 6 小时执行 pg_dump 逻辑备份
0 */6 * * * pg_dump -U postgres -h localhost -p 5432 -Fc -f /backup/logical/$(date +%%Y%%m%%d_%%H).dump techtrade