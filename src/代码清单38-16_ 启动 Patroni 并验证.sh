# 启动 Patroni
sudo systemctl enable patroni
sudo systemctl start patroni

# 在任意节点验证
patronictl -c /etc/patroni/patroni.yml list