-- 归档2023年12月及之前的分区（12个月前）
-- 1. DETACH 分区
ALTER TABLE orders DETACH PARTITION orders_2023_12;

-- 2. 移动到归档表空间（可选）
ALTER TABLE orders_2023_12 SET TABLESPACE archive_tbs;

-- 3. 重命名为归档表
ALTER TABLE orders_2023_12 RENAME TO orders_archive_2023_12;

-- 4. 如需压缩存储
VACUUM FULL orders_archive_2023_12;

-- 验证主表分区列表
\d+ orders