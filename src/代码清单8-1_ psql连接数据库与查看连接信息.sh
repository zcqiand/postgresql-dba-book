# 以postgres超级用户本地连接（peer认证，不需要密码）
# -U postgres：指定连接用户
# -d postgres：指定目标数据库
sudo -u postgres psql -U postgres -d postgres

# TCP/IP方式连接远程或本地数据库
# -h localhost：走TCP连接（区别于Unix套接字）
psql -U postgres -h localhost -d postgres -p 5432

# 使用连接字符串（Connection URI）连接
psql 'postgresql://postgres:yourpassword@localhost:5432/postgres'

# 使用连接字符串（关键字参数格式）
psql 'host=localhost dbname=postgres user=postgres password=yourpassword port=5432'

# 查看当前连接信息
postgres=# \conninfo
# 预期输出：You are connected to database "postgres" as user "postgres" via socket in "/var/run/postgresql" at port "5432".

# 切换连接数据库
postgres=# \c techtrade
# 预期输出：You are now connected to database "techtrade" as user "postgres".