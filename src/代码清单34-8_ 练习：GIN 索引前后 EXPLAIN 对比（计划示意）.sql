-- 以下计划均为示意：节点形态以你的 PG 18.4 实测为准，
-- 但「无索引走 Seq Scan、有 GIN 走 Bitmap Index Scan」的形态是确定的；
-- 具体执行时间以 EXPLAIN ANALYZE 的实际输出为准，勿与任何教程数字对照

-- 1) 无索引：ext @> 只能对每个分区做全表顺序扫描
EXPLAIN ANALYZE
SELECT sample_code FROM samples_parted WHERE ext @> '{"产地":"浙江"}';

-- 2) 建 GIN 索引并刷新统计后重跑同一条查询
CREATE INDEX idx_samples_parted_ext_gin ON samples_parted USING GIN (ext);
ANALYZE samples_parted;

EXPLAIN ANALYZE
SELECT sample_code FROM samples_parted WHERE ext @> '{"产地":"浙江"}';