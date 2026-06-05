# 1. 确认当前主库
patronictl -c /etc/patroni/patroni.yml list

# 2. 模拟主库宕机
sudo systemctl stop patroni

# 3. 等待 30 秒，观察日志
sudo journalctl -u patroni -f --no-pager -n 50

# 4. 确认新主已选出
patronictl -c /etc/patroni/patroni.yml list

# 5. 重新启动原主库
sudo systemctl start patroni
patronictl -c /etc/patroni/patroni.yml list