-- 1. B-tree 索引（默认类型，USING btree 可省略）
CREATE INDEX idx_products_category_id ON products(category_id);

-- 等价写法（显式指定类型）
CREATE INDEX idx_products_category_id_bt ON products USING btree (category_id);

-- 2. GIN 索引（JSONB 字段）
CREATE INDEX idx_products_attrs_gin ON products USING gin (attributes);

-- GIN 索引（JSONB 特定路径，使用 jsonb_path_ops 提高性能）
CREATE INDEX idx_products_attrs_path ON products USING gin (attributes jsonb_path_ops);

-- 3. BRIN 索引（时序数据，按时间排序列）
CREATE INDEX idx_orders_created_brin ON orders USING brin (created_at)
    WITH (pages_per_range = 32);
-- pages_per_range：每个摘要块覆盖的磁盘页数，默认128
-- 值越小精度越高但索引越大，值越大精度越低但索引越小