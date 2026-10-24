-- 检测业务系统样品分区表
CREATE TABLE samples (
    sample_id     BIGSERIAL,
    created_at    TIMESTAMP NOT NULL DEFAULT NOW(),
    client_id     BIGINT NOT NULL,
    sample_type   VARCHAR(64) NOT NULL,
    status        VARCHAR(20) NOT NULL DEFAULT 'registered',
    PRIMARY KEY (sample_id, created_at)
) PARTITION BY RANGE (created_at);

-- 创建索引（自动覆盖所有分区）
CREATE INDEX idx_samples_client ON samples (client_id);
CREATE INDEX idx_samples_status ON samples (status);

-- 创建2024年1月到2026年12月的月度分区
DO $$
DECLARE
    start_date DATE := '2024-01-01';
    end_date DATE;
    partition_name TEXT;
    i INTEGER;
BEGIN
    FOR i IN 0..35 LOOP
        start_date := DATE '2024-01-01' + (i || ' months')::INTERVAL;
        end_date := start_date + '1 month'::INTERVAL;
        partition_name := 'samples_' || TO_CHAR(start_date, 'YYYY_MM');

        EXECUTE FORMAT (
            'CREATE TABLE %I PARTITION OF samples FOR VALUES FROM (%L) TO (%L)',
            partition_name,
            start_date,
            end_date
        );
    END LOOP;
END $$;

-- 验证分区结构
\d+ samples