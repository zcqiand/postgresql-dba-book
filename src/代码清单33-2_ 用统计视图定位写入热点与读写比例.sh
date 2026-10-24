-- 读写画像：seq_scan/idx_scan 是读侧计数，n_tup_ins/upd/del 是写侧计数
\c lab_mgmt
SELECT relname,
       seq_scan,
       idx_scan,
       n_tup_ins,
       n_tup_upd,
       n_tup_del,
       n_live_tup,
       n_dead_tup
FROM pg_stat_user_tables
WHERE relname IN ('contracts', 'sample_receipts', 'samples', 'test_records')
ORDER BY n_tup_ins + n_tup_upd + n_tup_del DESC;

-- 判读口径：
--   idx_scan 远大于 seq_scan → 索引在干活，读侧健康
--   seq_scan 很高且 n_live_tup 大 → 有查询在走全表，回去补索引或改 SQL
--   n_tup_upd/del 高且 n_dead_tup 涨得快 → 表在膨胀，关注 autovacuum 参数