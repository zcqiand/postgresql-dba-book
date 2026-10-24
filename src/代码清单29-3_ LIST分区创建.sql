-- 1. 创建按地区 LIST 分区
CREATE TABLE customer_events (
    event_id   BIGSERIAL,
    region     VARCHAR(20) NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    payload    JSONB
) PARTITION BY LIST (region);

-- 2. 按地区分区
CREATE TABLE customer_events_north PARTITION OF customer_events
    FOR VALUES IN ('north');
CREATE TABLE customer_events_south PARTITION OF customer_events
    FOR VALUES IN ('south');
CREATE TABLE customer_events_east PARTITION OF customer_events
    FOR VALUES IN ('east');
CREATE TABLE customer_events_west PARTITION OF customer_events
    FOR VALUES IN ('west');

-- 3. 默认分区（捕获未匹配的行，必须有）
CREATE TABLE customer_events_default PARTITION OF customer_events
    DEFAULT;