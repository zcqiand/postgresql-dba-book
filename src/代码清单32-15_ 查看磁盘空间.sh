# 步骤1：查看磁盘空间
df -h

# 步骤2：查看 PostgreSQL 数据目录大小
du -sh /var/lib/postgresql/18/main/

# 步骤3：查看各数据库大小
psql -U postgres -c "SELECT datname, pg_database_size(oid) AS size FROM pg_database ORDER BY size DESC;"