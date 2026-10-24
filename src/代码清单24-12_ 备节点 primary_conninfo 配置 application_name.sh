# 备节点的 postgresql.auto.conf（由 pg_basebackup -R 自动生成时需修改）
primary_conninfo = 'host=192.168.1.10 port=5432 user=replicator password=your_secure_password application_name=standby1'