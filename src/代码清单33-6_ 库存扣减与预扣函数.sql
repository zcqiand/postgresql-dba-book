-- 库存扣减函数（乐观锁版本）
CREATE OR REPLACE FUNCTION fn_reduce_stock(
    p_sku_id INTEGER,
    p_quantity INTEGER,
    p_order_id INTEGER DEFAULT NULL,
    p_operator_id INTEGER DEFAULT NULL
) RETURNS BOOLEAN AS $$
DECLARE
    v_current_stock INTEGER;
    v_new_stock INTEGER;
BEGIN
    -- 先查询当前库存
    SELECT stock INTO v_current_stock
    FROM sku WHERE id = p_sku_id FOR UPDATE;

    -- 检查库存是否充足
    IF v_current_stock < p_quantity THEN
        RETURN FALSE;  -- 库存不足
    END IF;

    -- 扣减库存
    UPDATE sku
    SET stock = stock - p_quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = p_sku_id;

    -- 记录库存流水
    INSERT INTO stock_log (sku_id, order_id, change_type, quantity_before, quantity_change, quantity_after, operator_id)
    VALUES (p_sku_id, p_order_id, 2, v_current_stock, -p_quantity, v_current_stock - p_quantity, p_operator_id);

    RETURN TRUE;
END;
$$ LANGUAGE plpgsql;

-- 库存预扣函数（下单时调用）
CREATE OR REPLACE FUNCTION fn_reserve_stock(
    p_sku_id INTEGER,
    p_quantity INTEGER,
    p_order_id INTEGER
) RETURNS BOOLEAN AS $$
DECLARE
    v_available_stock INTEGER;
BEGIN
    SELECT stock - reserved_stock INTO v_available_stock
    FROM sku WHERE id = p_sku_id FOR UPDATE;

    IF v_available_stock < p_quantity THEN
        RETURN FALSE;
    END IF;

    UPDATE sku
    SET reserved_stock = reserved_stock + p_quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = p_sku_id;

    INSERT INTO stock_log (sku_id, order_id, change_type, quantity_before, quantity_change, quantity_after)
    VALUES (p_sku_id, p_order_id, 3, v_available_stock, p_quantity, v_available_stock - p_quantity);

    RETURN TRUE;
END;
$$ LANGUAGE plpgsql;