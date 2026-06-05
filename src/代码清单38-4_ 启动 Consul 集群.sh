# 启用并启动 Consul
sudo systemctl daemon-reload
sudo systemctl enable consul
sudo systemctl start consul

# 在任意节点验证集群状态
consul members

# 预期输出：
# Node          Address              Status  Type    Build   Protocol  DC
# pg-ha-01      192.168.1.101:8301   alive   server  1.19    2        pg-ha-dc
# pg-ha-02      192.168.1.102:8301  alive   server  1.19    2        pg-ha-dc
# pg-ha-03      192.168.1.103:8301  alive   server  1.19    2        pg-ha-dc