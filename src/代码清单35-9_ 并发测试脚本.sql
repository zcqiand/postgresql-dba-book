
-- 测试准备：重置库存
UPDATE products SET stock = 100, version = 1 WHERE product_id = 1;

-- 使用 pgbench 进行并发测试
-- 1. 创建测试脚本
DROP TABLE IF EXISTS pgbench_accounts CASCADE;

-- 2. 使用 psql 进行手动并发测试（模拟10个并发）
-- 会话1
SELECT create_order_pessimistic(1, 1, NULL, 1);  -- 悲观锁

-- 会话2-10（并行执行）
SELECT create_order_optimistic(1, 1, NULL, 1);  -- 乐观锁

-- 3. 验证结果
-- 检查最终库存（应为 90）
SELECT stock FROM products WHERE product_id = 1;
-- 检查订单数量（应为 10）
SELECT COUNT(*) FROM orders WHERE product_id = 1;

-- 4. 检查是否有超卖（库存不应为负）
SELECT CASE WHEN stock < 0 THEN '超卖！' ELSE '正常' END AS result
FROM products WHERE product_id = 1;

-- 5. 对比测试：热点商品（库存=10，并发100）
UPDATE products SET stock = 10, version = 1 WHERE product_id = 1;
TRUNCATE orders;

-- 使用 pg_advisory_lock 模拟分布式锁（单机测试）
CREATE OR REPLACE FUNCTION create_order_with_advisory(
    p_user_id BIGINT, p_product_id BIGINT, p_sku_id VARCHAR(32), p_quantity INTEGER
) RETURNS BIGINT AS $$
DECLARE v_order_id BIGINT; v_stock INTEGER; v_price NUMERIC(10,2);
BEGIN
    BEGIN
    -- 获取咨询锁（基于product_id）
    PERFORM pg_advisory_lock(p_product_id);
    
    SELECT price, stock INTO v_price, v_stock FROM products WHERE product_id = p_product_id;
    IF v_stock < p_quantity THEN RAISE EXCEPTION '库存不足'; END IF;
    UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;
    INSERT INTO orders (order_no, user_id, product_id, sku_id, quantity, unit_price, total_amount, status)
    VALUES ('ORD'||TO_CHAR(CURRENT_TIMESTAMP,'YYYYMMDDHH24MISS')||LPAD(nextval('seq_order_no')::TEXT,6,'0'),
            p_user_id, p_product_id, p_sku_id, p_quantity, v_price, v_price * p_quantity, 1)
    RETURNING order_id INTO v_order_id;
    
    PERFORM pg_advisory_unlock(p_product_id);
    COMMIT;
    RETURN v_order_id;
    EXCEPTION WHEN OTHERS THEN
        PERFORM pg_advisory_unlock(p_product_id);
        ROLLBACK;
        RAISE;
    END;
$$ LANGUAGE plpgsql;