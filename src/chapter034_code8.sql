-- 代码清单34-6: GIN索引创建与性能验证

-- 1. 创建 GIN 索引（支持 JSONB 查询）
-- sku_attrs 使用 jsonb_path_ops 操作符类（更紧凑，查询更快）
CREATE INDEX idx_products_sku_attrs ON products USING GIN (sku_attrs jsonb_path_ops);

-- dynamic_attrs 使用默认操作符类（支持更多查询类型）
CREATE INDEX idx_products_dynamic_attrs ON products USING GIN (dynamic_attrs);

-- 2. 创建复合 GIN 索引（支持多条件查询）
CREATE INDEX idx_products_multi ON products USING GIN (
    (sku_attrs -> '$.[*].color' jsonb_path_ops),
    (dynamic_attrs -> 'tags' jsonb_path_ops)
);

-- 3. 验证索引使用情况
-- 3.1 查看查询计划
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT product_id, title
FROM products
WHERE dynamic_attrs @> '{"customization": {"embroidery": true}}'
  AND sku_attrs @> '[{"color": "白色"}]';

-- 3.2 对比有索引 vs 无索引的性能
-- 强制不使用索引
SET enable_indexscan = off;
EXPLAIN (ANALYZE, TIMING)
SELECT product_id, title
FROM products
WHERE dynamic_attrs @> '{"customization": {"embroidery": true}}';

SET enable_indexscan = on;  -- 恢复正常

-- 4. 查看索引大小
SELECT 
    schemaname,
    tablename,
    indexname,
    pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
WHERE schemaname = 'public'
  AND tablename = 'products'
ORDER BY pg_relation_size(indexrelid) DESC;

-- 5. 查看索引使用统计
SELECT 
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE relname = 'products'
  AND indexrelname LIKE '%sku_attrs%' 
   OR indexrelname LIKE '%dynamic_attrs%';

-- 6. 分析查询性能
-- 启用 auto_explain 查看慢查询
SET auto_explain.log_min_duration = '100ms';
SET auto_explain.log = on;

COMMENT ON INDEX idx_products_sku_attrs IS 'GIN索引：支持SKU颜色/尺码等属性筛选';
COMMENT ON INDEX idx_products_dynamic_attrs IS 'GIN索引：支持动态属性标签检索';
<!-- src:kp-034-01, kp-034-04 -->

**警告：商品表分区数量过多会增加查询planning时间**

分区数量建议：
- 每个分区保持 100万-500万行
- 总分区数不超过 100 个
- 对于超大规模（亿级），考虑二级分区（品类+年月）

<!-- src:kp-034-02, kp-034-04 -->

## 34.4　商品属性存储选型：JSONB vs EAV vs 宽表

### 34.4.1　决策树：如何选择商品存储方案