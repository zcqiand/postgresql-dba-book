# 以 postgres 用户登录每台节点
sudo -u postgres /usr/lib/postgresql/18/bin/initdb -D /var/lib/postgresql/18/main
sudo -u postgres mkdir -p /var/lib/postgresql/18/main/wal_archive
sudo -u postgres chmod 700 /var/lib/postgresql/18/main