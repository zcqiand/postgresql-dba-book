\c lab_mgmt

-- 分区结构：\d+ 能看到分区键与两个子分区的边界
\d+ samples_parted

-- 裁剪验证：带 created_at 过滤时计划里应只剩 10 月分区（输出为示意）
EXPLAIN
SELECT count(*) FROM samples_parted
WHERE created_at >= '2026-10-01' AND created_at < '2026-11-01';

-- 索引清单：主键索引与 GIN 索引都必须在
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'samples_parted';