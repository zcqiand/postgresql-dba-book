# 格式1：Connection URI（推荐用于Docker/云环境）
psql 'postgresql://postgres:secret123@db.example.com:5432/techtrade?connect_timeout=10'

# 格式2：DSN关键字参数格式（适合脚本中拼接）
psql 'host=db.example.com dbname=techtrade user=postgres password=secret123 port=5432'

# 格式3：环境变量方式（适合生产敏感信息不写进脚本）
export PGPASSWORD='secret123'
export PGHOST='db.example.com'
export PGDATABASE='techtrade'
export PGUSER='postgres'
psql

# 格式4：使用 ~/.pgpass 文件存储密码（需要 chmod 0600）
# ~/.pgpass 文件格式：主机:端口:数据库:用户名:密码
chmod 0600 ~/.pgpass
psql -h db.example.com -U postgres -d techtrade