# /etc/patroni/patroni.yml
postgresql:
  name: postgresql_node1
  scope: fintech_cluster
  listen: 0.0.0.0:5432
  connect_address: 192.168.1.101:5432
  data_dir: /var/lib/postgresql/18/main
  authentication:
    replication:
      username: replicator
      password: repl_password_2024
    superuser:
      username: postgres
      password: postgres_password_2024
  parameters:
    wal_level: replica
    max_wal_senders: 10
    max_replication_slots: 10
    wal_keep_size: 2GB
    synchronous_commit: on
    synchronous_standby_names: 'standby1,standby2'
  recovery_conf:
    restore_command: cp /var/lib/postgresql/18/main/wal_archive/%f %p

dcs:
 ttl: 30
 loop_wait: 10
  retry_timeout: 10
  maximum_lag_on_failover: 1048576
  postgresql:
    use_pg_rewind: true
    use_slots: true
  etcd:
    hosts: 192.168.1.101:2379,192.168.2.101:2379,192.168.3.101:2379
    base_path: /patroni

restapi:
  listen: 0.0.0.0:8008
  connect_address: 192.168.1.101:8008