# 下载并解压 postgres_exporter
wget https://github.com/prometheus-community/postgres_exporter/releases/download/v0.15.0/postgres_exporter-0.15.0.linux-amd64.tar.gz
tar -xzf postgres_exporter-0.15.0.linux-amd64.tar.gz
cd postgres_exporter-0.15.0.linux-amd64

# 设置环境变量，指定 PostgreSQL 连接信息
# DATA_SOURCE_NAME 格式：postgres://用户名:密码@localhost:5432/数据库名?sslmode=disable
export DATA_SOURCE_NAME="postgres://postgres:你的密码@localhost:5432/postgres?sslmode=disable"

# 测试运行（前台）
./postgres_exporter --web.listen-address=:9187

# 验证指标输出（另一终端）
curl -s http://localhost:9187/metrics | head -50