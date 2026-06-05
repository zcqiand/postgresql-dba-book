# 基本格式
pg_dump -U <用户名> -h <主机> -p <端口> -Fc -f <输出文件> <数据库名>

# 实际示例：备份 techtrade 数据库，使用自定义格式
pg_dump -U postgres -h localhost -p 5432 -Fc -f /backup/techtrade_$(date +%%Y%%m%%d).dump techtrade

# 如果需要压缩（自定义格式默认压缩）
pg_dump -U postgres -h localhost -p 5432 -Fc -Z 9 -f /backup/techtrade_$(date +%%Y%%m%%d).dump techtrade