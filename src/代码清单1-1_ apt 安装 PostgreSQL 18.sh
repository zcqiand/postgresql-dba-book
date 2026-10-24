# 安装 postgresql-common 包（提供仓库配置脚本）
sudo apt install -y postgresql-common

# 运行官方仓库自动配置脚本
# 该脚本会导入PGDG签名密钥并添加apt源
sudo /usr/share/postgresql-common/pgdg/apt.postgresql.org.sh

# 安装 PostgreSQL 18 服务端和客户端
sudo apt update
sudo apt install -y postgresql-18

# 安装完成后，检查服务状态
# PostgreSQL 安装后通常自动启动
sudo systemctl status postgresql