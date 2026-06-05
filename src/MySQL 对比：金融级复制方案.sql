-- MySQL Group Replication（MGR）：基于 Paxos 协议的同步复制
-- 优点：自动选主、数据强一致
-- 缺点：只有 MySQL 8.0.23+ 支持，仅限 InnoDB 表

-- MySQL 半同步复制（Semisync Replication）
-- 优点：至少一个从库收到数据才提交
-- 缺点：网络延迟直接影响主库性能

-- PostgreSQL 对应方案：
-- 同步流复制（synchronous streaming replication）
-- 优点：PostgreSQL 原生支持，配置简单
-- 缺点：主库等待从库确认，网络延迟影响性能