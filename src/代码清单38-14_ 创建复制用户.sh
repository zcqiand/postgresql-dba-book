# 在 Node-1（初始主库）上执行
sudo -u postgres psql -c "CREATE USER repl_user WITH REPLICATION ENCRYPTED PASSWORD '<你的密码>';"
sudo -u postgres psql -c "ALTER USER repl_user WITH replication;"