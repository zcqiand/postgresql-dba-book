
-- 创建无库存锁的版本（用于对比）
DROP FUNCTION IF EXISTS create_order_pessimistic;

CREATE OR REPLACE FUNCTION create_order_pessimistic(
    p_user_id BIGINT,
    p_product_id BIGINT,
    p_sku_id VARCHAR(32),
    p_quantity INTEGER
) RETURNS BIGINT AS $$
DECLARE
    v_order_id BIGINT;
    v_stock INTEGER;
    v_price NUMERIC(10,2);
BEGIN
    -- 开始事务
    BEGIN
    
    -- 1. 用 SELECT FOR UPDATE 锁定商品行（悲观锁）
    -- 注意：这一步会阻塞其他试图获取同一行锁的事务
    SELECT price, stock INTO v_price, v_stock
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;
    
    -- 2. 检查库存是否充足
    IF v_stock < p_quantity THEN
        RAISE EXCEPTION '库存不足：当前库存 %，需求数量 %', v_stock, p_quantity;
    END IF;
    
    -- 3. 扣减库存
    UPDATE products
    SET stock = stock - p_quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE product_id = p_product_id;
    
    -- 4. 创建订单
    INSERT INTO orders (order_no, user_id, product_id, sku_id, quantity, unit_price, total_amount, status)
    VALUES (
        'ORD' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDDHH24MISS') || LPAD(nextval('seq_order_no')::TEXT, 6, '0'),
        p_user_id,
        p_product_id,
        p_sku_id,
        p_quantity,
        v_price,
        v_price * p_quantity,
        1  -- 待支付
    )
    RETURNING order_id INTO v_order_id;
    
    -- 5. 提交事务
    COMMIT;
    
    RETURN v_order_id;
    
    EXCEPTION WHEN OTHERS THEN
        -- 回滚事务
        ROLLBACK;
        RAISE;
    END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION create_order_pessimistic IS '悲观锁实现：订单创建与库存扣减原子操作';