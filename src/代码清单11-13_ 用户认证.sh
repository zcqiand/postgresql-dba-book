sudo -u postgres psql -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolname IN ('techtarde_app', 'postgres')" > /tmp/userlist.txt
sudo cp /tmp/userlist.txt /etc/pgbouncer/userlist.txt
sudo chmod 0600 /etc/pgbouncer/userlist.txt
sudo chown postgres:postgres /etc/pgbouncer/userlist.txt