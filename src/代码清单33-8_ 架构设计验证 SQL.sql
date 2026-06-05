-- 表结构、索引、外键、数据量检查
SELECT '表数量' AS check_item, COUNT(*) AS result FROM information_schema.tables WHERE table_schema = 'public' AND table_type = 'BASE TABLE';
SELECT '索引数量' AS check_item, COUNT(*) AS result FROM pg_indexes WHERE schemaname = 'public';
SELECT '外键数量' AS check_item, COUNT(*) AS result FROM information_schema.table_constraints WHERE constraint_type = 'FOREIGN KEY' AND table_schema = 'public';
SELECT 'users表大小' AS table_name, pg_sizepretty(pg_total_relation_size('users')) AS size UNION ALL
SELECT 'orders表大小', pg_sizepretty(pg_total_relation_size('orders')) UNION ALL
SELECT 'sku表大小', pg_sizepretty(pg_total_relation_size('sku')) ORDER BY table_name;