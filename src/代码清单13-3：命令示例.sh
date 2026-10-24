# 基本恢复语法
pg_restore -U <用户名> -h <主机> -p <端口> -d <目标数据库> <备份文件>

# 示例：从自定义格式备份恢复（目标数据库必须存在）
createdb -U postgres techtrade_restore  # 先创建空数据库
pg_restore -U postgres -h localhost -p 5432 -d techtrade_restore /backup/techtrade_20250604.dump

# 如果目标数据库已存在且有数据，使用 -c 参数先删除再创建
pg_restore -U postgres -h localhost -p 5432 -c -d techtrade_restore /backup/techtrade_20250604.dump