# 从 PostgreSQL 获取应用用户的 SCRAM 哈希
sudo -u postgres psql -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolname IN ('techtarde_app', 'postgres')" > /tmp/userlist.txt

# 复制到 PgBouncer 配置目录
sudo cp /tmp/userlist.txt /etc/pgbouncer/userlist.txt
sudo chmod 0600 /etc/pgbouncer/userlist.txt
sudo chown postgres:postgres /etc/pgbouncer/userlist.txt