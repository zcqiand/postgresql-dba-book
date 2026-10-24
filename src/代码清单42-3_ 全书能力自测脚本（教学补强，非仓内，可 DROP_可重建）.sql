-- 教学补强：五项自测对应五类核心交付物，教学库 identity_saas（PostgreSQL 18.4）
-- 自测一：复制监控视图可查（第 24/39 章口径，主库上应返回非空结果集）
SELECT application_name, replay_lag FROM pg_stat_replication;
-- 自测二：授权码一次性消费的唯一索引在位（第 39 章）。CREATE UNIQUE INDEX
-- 建的唯一索引不进 pg_constraint，索引与约束各查各的目录
SELECT count(*) AS uk_code_ready FROM pg_indexes
 WHERE indexname = 'uk_oauth_code' AND tablename = 'oauth_code';
-- 自测三：令牌异步分发的发布在位（第 37 章）
SELECT count(*) AS token_pub_ready FROM pg_publication WHERE pubname = 'token_pub';
-- 自测四：压测探针租户无残留（第 40 章，应为 0）
SELECT count(*) AS probe_left FROM tenant WHERE tenant_key = 'load_tenant';
-- 自测五：变更登记可闭环（第 41 章定稿口径：RETURNING 回填 id，UPDATE 带 id 限定）
INSERT INTO sop_change_log (change_type, target_key, approved_by, tested_in)
VALUES ('self_test', 'tenant_key=demo_tenant', 'dba_lead', 'ch42-self-test')
RETURNING id AS change_id, created_at AS change_at
\gset
UPDATE sop_change_log SET executed_at = now()
 WHERE change_type = 'self_test' AND executed_at IS NULL AND id = :change_id;