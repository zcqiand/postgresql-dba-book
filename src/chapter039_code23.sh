# 原主节点恢复后，作为新备节点重新加入集群
sudo -u postgres pg_ctl -D /var/lib/postgresql/18/main promote

# 配置连接指向新主
sudo -u postgres psql -c "ALTER SYSTEM SET primary_conninfo = 'host=<新主节点IP> port=5432 user=replicator password=<密码>';"
sudo -u postgres psql -c "SELECT pg_reload_conf();"

# 创建 standby.signal
sudo -u postgres touch /var/lib/postgresql/18/main/standby.signal