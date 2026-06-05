-- 代码清单34-4: 全文搜索配置

-- 1. 启用中文分词插件（需要先安装 zhparser）
CREATE EXTENSION IF NOT EXISTS zhparser;

-- 2. 创建文本搜索配置
CREATE TEXT SEARCH CONFIGURATION zhcfg (parser = zhparser);
ALTER TEXT SEARCH CONFIGURATION zhcfg ADD MAPPING FOR n,v,a,i,e,l WITH simple;

-- 3. 创建带 search_vector 的表
CREATE TABLE products_search (
    product_id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    search_vector TSVECTOR
);

-- 4. 创建 GIN 索引
CREATE INDEX idx_products_search_zh ON products_search USING GIN (search_vector);

-- 5. 插入数据并生成搜索向量
INSERT INTO products_search (title, description, search_vector)
VALUES (
    '夏季男士纯棉T恤 透气休闲',
    '采用100%纯棉面料，透气舒适，适合夏季穿着，多色可选',
    setweight(to_tsvector('zhcfg', '夏季'), 'A') ||
    setweight(to_tsvector('zhcfg', '男士'), 'A') ||
    setweight(to_tsvector('zhcfg', '纯棉'), 'A') ||
    setweight(to_tsvector('zhcfg', 'T恤'), 'A') ||
    setweight(to_tsvector('zhcfg', '透气'), 'B') ||
    setweight(to_tsvector('zhcfg', '休闲'), 'B')
);

-- 6. 搜索查询
-- 6.1 基础搜索：搜索包含"纯棉T恤"的商品
SELECT product_id, title, ts_rank(search_vector, query) AS rank
FROM products_search, to_tsquery('zhcfg', '纯棉 & T恤') query
WHERE search_vector @@ query
ORDER BY rank DESC;

-- 6.2 短语搜索：搜索"纯棉T恤"的精确短语
SELECT product_id, title
FROM products_search
WHERE to_tsvector('zhcfg', title || ' ' || COALESCE(description, '')) 
    @@ phraseto_tsquery('zhcfg', '纯棉 T恤');

-- 6.3 前缀搜索：搜索"纯"开头的词
SELECT product_id, title
FROM products_search
WHERE search_vector @@ to_tsquery('zhcfg', '纯:*');

-- 7. 搜索结果排序
-- 按相关性（ts_rank）排序
SELECT product_id, title, 
    ts_rank(search_vector, query) AS rank,
    ts_headline('zhcfg', title, query) AS headline
FROM products_search, to_tsquery('zhcfg', '纯棉 T恤') query
WHERE search_vector @@ query
ORDER BY rank DESC
LIMIT 20;

-- 8. 搜索结果高亮
-- 使用 ts_headline 生成搜索结果高亮
SELECT 
    product_id,
    ts_headline('zhcfg', title, query, 'MaxWords=20') AS highlighted_title,
    ts_headline('zhcfg', COALESCE(description, ''), query, 'MaxWords=30') AS highlighted_desc
FROM products_search, to_tsquery('zhcfg', '纯棉') query
WHERE search_vector @@ query;

COMMENT ON TABLE products_search IS '商品搜索表，用于全文检索';
COMMENT ON COLUMN products_search.search_vector IS '搜索向量，由触发器自动维护';
<!-- src:kp-034-03 -->