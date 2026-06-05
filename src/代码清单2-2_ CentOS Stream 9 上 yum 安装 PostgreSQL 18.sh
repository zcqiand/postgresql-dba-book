# 1. 禁用系统自带的 PostgreSQL 模块
sudo dnf -y module reset postgresql

# 2. 安装 EPEL 仓库
sudo dnf install -y epel-release

# 3. 添加 PGDG 官方 yum 仓库
sudo dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm

# 4. 安装 PostgreSQL 18
sudo dnf install -y postgresql18-server postgresql18-contrib

# 5. 初始化集群（默认数据目录 /var/lib/pgsql/18/data）
sudo /usr/pgsql-18/bin/postgresql-18-setup initdb

# 6. 启动并设置开机自启
sudo systemctl start postgresql-18
sudo systemctl enable postgresql-18

# 7. 验证服务和版本
sudo systemctl status postgresql-18
sudo -u postgres /usr/pgsql-18/bin/psql -c "SELECT version();"