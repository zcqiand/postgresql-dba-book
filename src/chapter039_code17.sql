-- 在主节点执行

-- 1. 创建发布（只发布流水表）
CREATE PUBLICATION dr_trade_publication FOR TABLE trade_journal, trade_detail;

-- 2. 查看发布状态
SELECT * FROM pg_publication_tables;

-- 在异地备节点执行

-- 3. 创建订阅
CREATE SUBSCRIPTION dr_trade_subscription 
    CONNECTION 'host=192.168.56.101 port=5432 user=replicator password=<密码> dbname=postgres'
    PUBLICATION dr_trade_publication
    WITH (copy_data = true);

-- 4. 验证订阅状态
SELECT * FROM pg_stat_subscription;

-- 5. 确认表已同步
SELECT count(*) FROM trade_journal;
SELECT count(*) FROM trade_detail;