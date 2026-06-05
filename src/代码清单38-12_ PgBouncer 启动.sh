# 提取用户密码并启动
sudo -u postgres psql -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolcanlogin;" | sudo tee /etc/pgbouncer/userlist.txt
sudo systemctl enable pgbouncer && sudo systemctl restart pgbouncer