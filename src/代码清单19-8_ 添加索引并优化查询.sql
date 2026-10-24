-- 优化1：为 status 列创建索引（精确过滤条件）
CREATE INDEX idx_products_status ON products(status);

-- 优化2：将 ILIKE '%手机%' 改为更精确的查询
-- 如果业务允许前缀匹配，用 ILIKE '手机%' 可以走索引
-- 如果必须全文模糊搜索，使用 pg_trgm 扩展（PG 18 内置支持）
CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- 创建 trigram 索引支持 ILIKE 模糊查询
CREATE INDEX idx_products_name_trgm ON products
USING gin (name gin_trgm_ops);

-- 优化3：更新统计信息
ANALYZE products;