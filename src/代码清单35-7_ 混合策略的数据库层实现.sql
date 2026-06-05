
-- 库存预扣减表（记录预扣减但未确认的库存）
DROP TABLE IF EXISTS inventory_prelock CASCADE;

CREATE TABLE inventory_prelock (
    prelock_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    order_no VARCHAR(32),
    quantity INTEGER NOT NULL,
    status SMALLINT NOT NULL DEFAULT 1,
    -- status: 1=预扣减待确认 2=已确认 3=已释放
    expires_at TIMESTAMP NOT NULL,  -- 预扣减过期时间
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_prelock_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE INDEX idx_prelock_expires ON inventory_prelock (expires_at) WHERE status = 1;
CREATE INDEX idx_prelock_product ON inventory_prelock (product_id, status);

-- 确认预扣减（库存worker调用）
CREATE OR REPLACE FUNCTION confirm_prelock(
    p_order_no VARCHAR(32)
) RETURNS BOOLEAN AS $$
DECLARE
    v_prelock RECORD;
    v_rows INTEGER;
BEGIN
    -- 1. 查找预扣减记录
    SELECT * INTO v_prelock
    FROM inventory_prelock
    WHERE order_no = p_order_no AND status = 1 AND expires_at > CURRENT_TIMESTAMP;
    
    IF NOT FOUND THEN
        RETURN FALSE;  -- 预扣减不存在或已过期
    END IF;
    
    -- 2. 乐观锁扣减实际库存
    UPDATE products
    SET stock = stock - v_prelock.quantity,
        updated_at = CURRENT_TIMESTAMP
    WHERE product_id = v_prelock.product_id
      AND stock >= v_prelock.quantity;  -- 库存足够
    
    GET DIAGNOSTICS v_rows = ROW_COUNT;
    
    IF v_rows = 0 THEN
        -- 库存不足，释放预扣减
        UPDATE inventory_prelock SET status = 3 WHERE prelock_id = v_prelock.prelock_id;
        RETURN FALSE;
    END IF;
    
    -- 3. 更新预扣减状态为已确认
    UPDATE inventory_prelock SET status = 2 WHERE prelock_id = v_prelock.prelock_id;
    
    RETURN TRUE;
    
    EXCEPTION WHEN OTHERS THEN
        ROLLBACK;
        RETURN FALSE;
    END;
$$ LANGUAGE plpgsql;

-- 释放过期预扣减（定时任务调用）
CREATE OR REPLACE FUNCTION release_expired_prelock() RETURNS INTEGER AS $$
DECLARE
    v_released INTEGER := 0;
BEGIN
    UPDATE inventory_prelock
    SET status = 3
    WHERE status = 1 AND expires_at < CURRENT_TIMESTAMP;
    
    GET DIAGNOSTICS v_released = ROW_COUNT;
    
    RETURN v_released;
END;
$$ LANGUAGE plpgsql;