
-- 检查现有索引使用情况
SELECT
    schemaname,
    tablename,
    indexname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE idx_scan = 0
ORDER BY pg_relation_size(indexrelid) DESC;

-- 常见优化索引：
-- 1. 覆盖索引：包含查询所需的所有列
CREATE INDEX idx_orders_user_created 
ON orders (user_id, created_at DESC) 
INCLUDE (order_id, order_no, quantity, total_amount);

-- 2. 表达式索引：加速函数调用
CREATE INDEX idx_users_email_lower 
ON users (lower(email));

-- 3. 部分索引：只索引热点数据
CREATE INDEX idx_orders_pending 
ON orders (created_at) 
WHERE status = 1;  -- 只索引待处理订单

-- 4. 复合索引：注意列顺序（等值查询列在前，范围查询列在后）
CREATE INDEX idx_products_category_stock 
ON products (category_id, stock DESC) 
WHERE stock > 0;