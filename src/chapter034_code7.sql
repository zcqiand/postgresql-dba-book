-- 代码清单34-5: 自动维护search_vector的触发器

-- 创建维护触发器的函数
CREATE OR REPLACE FUNCTION products_search_trigger()
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := 
        setweight(to_tsvector('zhcfg', COALESCE(NEW.title, '')), 'A') ||
        setweight(to_tsvector('zhcfg', COALESCE(NEW.description, '')), 'B');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER products_search_update
    BEFORE INSERT OR UPDATE ON products_search
    FOR EACH ROW
    EXECUTE FUNCTION products_search_trigger();

-- 测试触发器
INSERT INTO products_search (title, description)
VALUES ('测试商品', '这是一个测试商品的描述');

SELECT product_id, title, search_vector FROM products_search WHERE product_id = 1;
-- search_vector 应该自动包含：测试、商品、描述 等分词结果