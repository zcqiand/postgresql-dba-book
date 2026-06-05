# 基本语法
pg_basebackup -U <用户名> -h <主机> -p <端口> -D <备份目录> -Ft -z -P

# 实际示例：备份到 /backup/basebackup 目录
pg_basebackup -U postgres -h localhost -p 5432 -D /backup/basebackup -Ft -z -P