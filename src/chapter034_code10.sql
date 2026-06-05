-- 代码清单34-7: 二级分区示例（品类+年月）

-- 创建主分区表
CREATE TABLE products_partitioned (
    product_id BIGSERIAL,
    category_id INTEGER NOT NULL,
    created_at DATE NOT NULL,
    title VARCHAR(200),
    -- ... 其他字段
    PRIMARY KEY (product_id, category_id, created_at)
) PARTITION BY LIST (category_id);

-- 创建年月子分区
CREATE TABLE products_clothing_2024_01 PARTITION OF products_partitioned
    FOR VALUES IN (1)
    PARTITION BY RANGE (created_at);

CREATE TABLE products_clothing_2024_01_q1 PARTITION OF products_clothing_2024_01
    FOR VALUES FROM ('2024-01-01') TO ('2024-04-01');

-- 查询时使用分区裁剪
EXPLAIN (ANALYZE)
SELECT * FROM products_partitioned
WHERE category_id = 1
  AND created_at >= '2024-01-01'
  AND created_at < '2024-04-01';

-- 检查是否使用了分区裁剪
-- 输出应包含 "Partition wise join: on" 和 "Partition scans done: ..."