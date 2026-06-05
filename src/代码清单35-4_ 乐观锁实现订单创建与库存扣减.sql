
DROP FUNCTION IF EXISTS create_order_optimistic;

CREATE OR REPLACE FUNCTION create_order_optimistic(
    p_user_id BIGINT,
    p_product_id BIGINT,
    p_sku_id VARCHAR(32),
    p_quantity INTEGER
) RETURNS BIGINT AS $$
DECLARE
    v_order_id BIGINT;
    v_stock INTEGER;
    v_price NUMERIC(10,2);
    v_version INTEGER;
    v_current_version INTEGER;
BEGIN
    -- 开始事务
    BEGIN
    
    -- 1. 读取当前库存和版本号
    SELECT price, stock, version INTO v_price, v_stock, v_version
    FROM products
    WHERE product_id = p_product_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION '商品不存在：product_id = %', p_product_id;
    END IF;
    
    -- 2. 检查库存
    IF v_stock < p_quantity THEN
        RAISE EXCEPTION '库存不足：当前库存 %，需求数量 %', v_stock, p_quantity;
    END IF;
    
    -- 3. 乐观锁更新：只有版本号未变化时才更新
    UPDATE products
    SET stock = stock - p_quantity,
        version = version + 1,
        updated_at = CURRENT_TIMESTAMP
    WHERE product_id = p_product_id
      AND version = v_version;  -- 关键：版本号匹配检查
    
    -- 4. 检查是否更新成功（affected rows = 0 表示版本号已变化）
    IF NOT FOUND THEN
        RAISE EXCEPTION '并发冲突：库存已被其他事务修改，请重试';
    END IF;
    
    -- 5. 创建订单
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
    
    -- 6. 提交事务
    COMMIT;
    
    RETURN v_order_id;
    
    EXCEPTION WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
    END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION create_order_optimistic IS '乐观锁实现：版本号机制控制并发';