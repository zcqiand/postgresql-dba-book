# \o 之后所有查询结果写入文件，直到再遇到 \o 关闭
psql -U postgres -d lab_mgmt
\o capacity-baseline-lab-mgmt.txt
SELECT c.relname                       AS table_name,
       c.reltuples::bigint             AS est_rows,
       pg_size_pretty(pg_total_relation_size(c.oid)) AS total_size,
       CURRENT_TIMESTAMP               AS snapshot_at
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public'
  AND c.relkind = 'r'
  AND c.relname IN ('contracts', 'sample_receipts', 'samples', 'test_records')
ORDER BY pg_total_relation_size(c.oid) DESC;
\o
\q