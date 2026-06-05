-- 在主节点执行

-- 1. 设置同步备节点列表（可以是多个，用逗号分隔）
ALTER SYSTEM SET synchronous_standby_names = 'standby1';

-- 2. 设置同步提交级别
-- on: 等待WAL写入本地+备节点接收（默认）
-- remote_apply: 等待备节点重放完成（更强一致性）
ALTER SYSTEM SET synchronous_commit = 'on';

-- 3. 重载配置
SELECT pg_reload_conf();

-- 4. 查看当前同步状态
SELECT * FROM pg_stat_replication;
-- synchronous_舞台上会显示 sync_state: sync 或 async