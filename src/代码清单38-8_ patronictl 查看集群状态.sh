# 查看当前集群状态
patronictl -c /etc/patroni/patroni.yml list

# 预期输出：
# Cluster: postgres-cluster (928349837928374) ------
# Member        Host           Role    State     TL  Lag in MB
# pg-01/192.168.1.101  192.168.1.101  Leader  running   1  0.0
# pg-02/192.168.1.102  192.168.1.102  Replica streaming  1  0.0
# pg-03/192.168.1.103  192.168.1.103  Replica streaming  1  0.0