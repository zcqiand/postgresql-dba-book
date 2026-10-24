-- 接手 lab_mgmt 库时的例行盘点：行数是 autovacuum 维护的估算值（reltuples），
-- 大表上比 COUNT(*) 快几个数量级，盘点场景够用
\c lab_mgmt
SELECT c.relname                          AS table_name,
       c.reltuples::bigint                AS est_rows,
       pg_size_pretty(pg_total_relation_size(c.oid)) AS total_size,
       pg_size_pretty(pg_relation_size(c.oid))       AS table_only,
       pg_size_pretty(pg_indexes_size(c.oid))        AS indexes_size
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public'
  AND c.relkind = 'r'
  AND c.relname IN ('contracts', 'sample_receipts', 'samples',
                    'test_records', 'inspection_object_parameters')
ORDER BY pg_total_relation_size(c.oid) DESC;