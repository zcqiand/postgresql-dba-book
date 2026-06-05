# /etc/patroni/patroni.yml（从库节点配置差异部分）
postgresql:
  name: postgresql_node2
  scope: fintech_cluster
  connect_address: 192.168.2.101:5432
  parameters:
    primary_conninfo: host=192.168.1.101 port=5432 user=replicator password=repl_password_2024 application_name=standby1