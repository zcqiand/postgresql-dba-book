-- 正确：主键包含分区键
CREATE TABLE orders (
    order_id    BIGSERIAL,
    created_at  TIMESTAMP NOT NULL,
    customer_id BIGINT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    PRIMARY KEY (order_id, created_at)  -- 正确：包含 created_at
) PARTITION BY RANGE (created_at);

-- 错误：主键不包含分区键，会报错
CREATE TABLE orders_bad (
    order_id    BIGSERIAL,
    created_at  TIMESTAMP NOT NULL,
    PRIMARY KEY (order_id)  -- 错误：PG 会报错
) PARTITION BY RANGE (created_at);

-- 外键约束：分区表可以引用普通表，普通表也可以引用分区表
-- 分区表之间的外键约束有限制，需评估场景