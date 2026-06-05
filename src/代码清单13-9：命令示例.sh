# 1. 停止 PostgreSQL 服务
systemctl stop postgresql

# 2. 清理或移动旧的数据目录
mv /var/lib/postgresql/18/main /var/lib/postgresql/18/main_old

# 3. 解压备份文件到新目录
mkdir -p /var/lib/postgresql/18/main
tar -xzf /backup/basebackup/base.tar.gz -C /var/lib/postgresql/18/main

# 4. 设置正确权限
chown -R postgres:postgres /var/lib/postgresql/18/main
chmod 700 /var/lib/postgresql/18/main

# 5. 启动 PostgreSQL
systemctl start postgresql