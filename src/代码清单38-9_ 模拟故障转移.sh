# 1. 在主库（pg-01）上停止 Patroni，模拟主库宕机
# 注意：这里只是停止 Patroni，不停止 PostgreSQL（模拟 Patroni 进程崩溃）
sudo systemctl stop patroni

# 2. 观察日志，确认新主选举（等待约 30 秒）
# 日志路径：journalctl 或 /var/log/patroni.log
sudo journalctl -u patroni -f --no-pager

# 关键日志观察点：
# - "锁过期，尝试获取 leader 锁"
# - "成功获取 leader 锁，成为新主"
# - "正在提升 pg-02 为主库"

# 3. 再次查看集群状态，确认 pg-02 已切换为新主
patronictl -c /etc/patroni/patroni.yml list

# 4. 重新启动原主库，确认其作为从库加入集群
sudo systemctl start patroni
patronictl -c /etc/patroni/patroni.yml list

# 5. 此时 pg-01 应该显示为 Replica，正在从 pg-02 同步数据