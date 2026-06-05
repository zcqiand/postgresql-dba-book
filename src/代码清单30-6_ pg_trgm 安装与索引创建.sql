-- 安装扩展
CREATE EXTENSION pg_trgm;

-- 在商品名称列上创建 trigram 索引
CREATE INDEX idx_products_name_trgm ON products USING gin (name gin_trgm_ops);