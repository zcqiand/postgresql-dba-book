
DROP FUNCTION IF EXISTS create_order_skip_locked;

CREATE OR REPLACE FUNCTION create_order_skip_locked(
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
    BEGIN
    
    -- 1. 用 SKIP LOCKED 锁定行（已被锁定的行会被跳过，不会等待）
    SELECT price, stock INTO v_price, v_stock
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE SKIP LOCKED;
    
    -- 如果没有返回行，说明行被其他事务锁定
    IF NOT FOUND THEN
        RAISE EXCEPTION '商品正在被其他事务处理，请稍后重试';
    END IF;
    
    -- 2. 检查库存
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
        1
    )
    RETURNING order_id INTO v_order_id;
    
    COMMIT;
    
    RETURN v_order_id;
    
    EXCEPTION WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
    END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION create_order_skip_locked IS 'SKIP LOCKED 实现非阻塞库存扣减';