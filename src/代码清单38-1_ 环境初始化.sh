# 更新系统并安装基础依赖
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl wget gnupg2 ca-certificates lsb-release net-tools

# 添加 PostgreSQL APT 源（PG 18）
sudo sh -c 'echo "deb http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list'
curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/postgresql.gpg
sudo apt update

# 安装 PostgreSQL 18、Patroni
sudo apt install -y postgresql-18 postgresql-client-18 patroni

# Consul 直接用官方二进制（Ubuntu 24.04 默认仓库版本可能较旧）
cd /tmp
curl -fsSL https://releases.hashicorp.com/consul/1.19.0/consul_1.19.0_linux_amd64.zip -o consul.zip
unzip -o consul.zip
sudo mv consul /usr/local/bin/consul
sudo chmod +x /usr/local/bin/consul
rm consul.zip

# 创建 Consul 用户和数据目录（以非 root 用户运行）
sudo useradd -r -s /bin/false consul 2>/dev/null || true
sudo mkdir -p /var/lib/consul /etc/consul.d
sudo chown -R consul:consul /var/lib/consul /etc/consul.d