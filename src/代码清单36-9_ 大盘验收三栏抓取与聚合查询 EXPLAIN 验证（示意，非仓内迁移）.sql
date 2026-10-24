-- 教学示意：非仓内迁移。第一段把 36-4 三栏收敛为一次抓取，验收时逐项抄进基线。
-- 第 1 栏：慢查询 Top 5
SELECT left(query, 60) AS query_head, calls,
       round(mean_exec_time::numeric, 1) AS mean_ms
FROM pg_stat_statements
WHERE mean_exec_time > 100
ORDER BY total_exec_time DESC
LIMIT 5;
-- 第 2 栏：复制延迟（主库执行）
SELECT application_name,
       pg_wal_lsn_diff(pg_current_wal_lsn(), replay_lsn) AS replay_lag_bytes
FROM pg_stat_replication;
-- 第 3 栏：连接饱和度
SELECT count(*) AS total,
       count(*) FILTER (WHERE state = 'active') AS active
FROM pg_stat_activity
WHERE backend_type = 'client backend';

-- 第二段：SummaryService（M05.F01.I01）发到库里的那类过滤查询——
-- tenant + 报告类别过滤 sample_receipts；commission_date 在仓内是 varchar 存
-- ISO 日期，前缀范围按字典序恰好等价于日期序（第 34 章已论证）。
-- tenant_demo/RN-BNZH 为示意值，替换成你库里的真实租户与报告类别
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, commission_code, category_code, flow_status, result, report_code
FROM sample_receipts
WHERE tenant_id = 'tenant_demo'
  AND category_code = 'RN-BNZH'
  AND commission_date >= '2026-09-01'
  AND commission_date <= '2026-09-30';
-- 读计划看两处：①节点形态是 Index/Bitmap Index Scan 还是 Seq Scan——
-- 行数太少时优化器选 Seq Scan 属正常，把数据量加一个量级再判；
-- ②Buffers 一行里 shared hit 与 read 之比即缓存命中率，hit 远大于 read
-- 说明数据已常驻共享缓冲。反复验收跑第二次的数字比第一次好看，
-- 以第二次为准才是稳态口径