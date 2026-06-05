-- PostgreSQL核心问题集（可用于面试自测）

-- Q1: 解释MVCC机制，以及它如何影响VACUUM的需求
--    答案要点：行版本、事务ID、死元组产生原因、VACUUM清理机制

-- Q2: PostgreSQL进程模型与MySQL线程模型的核心差异是什么？
--    答案要点：进程vs线程、资源隔离、崩溃影响、连接管理

-- Q3: 什么情况下应该使用B-Tree索引？什么情况下应该使用GIN索引？
--    答案要点：B-Tree适用场景、GIN适用场景（JSONB/数组/全文搜索）

-- Q4: Patroni高可用集群中，fencing机制的作用是什么？
--    答案要点：防止脑裂、确保只有一台主库接受写入、保护数据一致性

-- Q5: PITR恢复的完整流程是什么？
--    答案要点：pg_basebackup→配置restore_command→重放WAL→确认恢复点