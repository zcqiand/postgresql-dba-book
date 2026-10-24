-- 示例：先按地区 LIST 分区，再按月份 RANGE 分区
CREATE TABLE global_sales (
    sale_id    BIGSERIAL,
    region     VARCHAR(20) NOT NULL,
    sale_date  DATE NOT NULL,
    amount     NUMERIC(12, 2) NOT NULL
) PARTITION BY LIST (region);

-- 北区：按月分区
CREATE TABLE global_sales_north PARTITION OF global_sales
    FOR VALUES IN ('north') PARTITION BY RANGE (sale_date);

CREATE TABLE global_sales_north_2024_01 PARTITION OF global_sales_north
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
CREATE TABLE global_sales_north_2024_02 PARTITION OF global_sales_north
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');

-- 南区：按月分区
CREATE TABLE global_sales_south PARTITION OF global_sales
    FOR VALUES IN ('south') PARTITION BY RANGE (sale_date);

CREATE TABLE global_sales_south_2024_01 PARTITION OF global_sales_south
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
CREATE TABLE global_sales_south_2024_02 PARTITION OF global_sales_south
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');