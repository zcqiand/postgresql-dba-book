-- ====== DETACH：脱离分区（分区变为独立表）======
-- 将2024年1月订单分区归档
ALTER TABLE orders DETACH PARTITION orders_2024_01;

-- 分区脱离后成为独立表，可以重命名、迁移到归档库
ALTER TABLE orders_2024_01 RENAME TO orders_archive_2024_01;

-- ====== ATTACH：挂载分区（将独立表转为分区）======
-- 新建一个独立表用于2024年12月订单
CREATE TABLE orders_2024_12 (
    like orders INCLUDING ALL
);

-- 挂载为分区表
ALTER TABLE orders ATTACH PARTITION orders_2024_12
    FOR VALUES FROM ('2024-12-01') TO ('2025-01-01');

-- ====== 分区交换（Partition Exchange）======
-- 更高效的方式：创建新分区表，直接交换
CREATE TABLE orders_2025_01 PARTITION OF orders
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');

-- 验证挂载
\d+ orders