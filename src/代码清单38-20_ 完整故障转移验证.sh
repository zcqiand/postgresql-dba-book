# 1. 在 PgBouncer 连接中执行一笔转账（模拟业务）
psql -h 192.168.1.103 -p 6432 -U postgres fintech -c \
  "BEGIN; UPDATE accounts SET balance = balance - 1000 WHERE account_no = 'ACC001'; UPDATE accounts SET balance = balance + 1000 WHERE account_no = 'ACC002'; COMMIT;"

# 2. 确认主库当前状态
patronictl -c /etc/patroni/patroni.yml list

# 3. 模拟主库彻底宕机（停止 PostgreSQL，不仅仅是 Patroni）
sudo systemctl stop patroni postgresql

# 4. 等待自动切换（约 30 秒）

# 5. 验证数据完整性
psql -h 192.168.1.103 -p 6432 -U postgres fintech -c "SELECT * FROM accounts;"

# 6. 确认切换后余额正确（应该没有丢失转账）
-- 预期：ACC001 = 9000, ACC002 = 51000