# 1. 更新系统包索引
sudo apt update

# 2. 安装基础工具
sudo apt install -y curl gnupg ca-certificates

# 3. 创建 keyring 目录
sudo install -d /usr/share/postgresql-common/pgdg

# 4. 下载 PGDG 官方仓库的 GPG key
curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | \
    sudo gpg --dearmor -o /usr/share/postgresql-common/pgdg/apt.postgresql.org.asc

# 5. 添加 PGDG 仓库（noble-pgdg 对应 Ubuntu 24.04）
echo "deb [signed-by=/usr/share/postgresql-common/pgdg/apt.postgresql.org.asc] https://apt.postgresql.org/pub/repos/apt noble-pgdg main" | \
    sudo tee /etc/apt/sources.list.d/pgdg.list

# 6. 重新更新 apt 索引
sudo apt update

# 7. 安装 PostgreSQL 18
sudo apt install -y postgresql-18 postgresql-client-18

# 8. 启动并设置开机自启
sudo systemctl start postgresql
sudo systemctl enable postgresql

# 9. 验证服务状态
sudo systemctl status postgresql

# 10. 切换到 postgres 用户验证版本
sudo -u postgres psql -c "SELECT version();"