-- 使用 pg_checksums 校验数据完整性
SELECT pg_enable_checksums();
sudo systemctl stop postgresql
sudo -u postgres /usr/lib/postgresql/18/bin/pg_checksums -D /var/lib/postgresql/18/main --check
sudo systemctl start postgresql

-- 跨节点数据行数比对
SELECT count(*) FROM trade_journal;  -- 主节点
SELECT count(*) FROM trade_journal;  -- 异地备节点，应相同