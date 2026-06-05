# 备份全局对象（角色、表空间等）
pg_dumpall -U postgres -h localhost -p 5432 -f /backup/global_$(date +%%Y%%m%%d).sql

# 备份所有数据库
pg_dumpall -U postgres -h localhost -p 5432 -Fc -f /backup/all_databases_$(date +%%Y%%m%%d).dump