-- 库存流水表（记录每次库存变动）
CREATE TABLE stock_log (
    id SERIAL PRIMARY KEY,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    order_id INTEGER REFERENCES orders(id),       -- 关联订单，可为空（其他变动）
    change_type SMALLINT NOT NULL,               -- 1:入库 2:扣减 3:锁定 4:释放 5:调整
    quantity_before INTEGER NOT NULL,            -- 变动前库存
    quantity_change INTEGER NOT NULL,           -- 变动数量（正数入库，负数扣减）
    quantity_after INTEGER NOT NULL,             -- 变动后库存
    reason VARCHAR(200),
    operator_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 库存扣减核心逻辑（使用 UPDATE RETURNING 保证原子性）
-- UPDATE sku SET stock = stock - :quantity WHERE id = :sku_id AND stock >= :quantity RETURNING id;
-- 如果 RETURNING 有结果，说明扣减成功；如果没有，说明库存不足