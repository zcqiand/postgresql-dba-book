\c lab_mgmt

-- 独立练习表：不要动已有的 samples 表
CREATE TABLE samples_parted (
    id          varchar(64) NOT NULL,
    receipt_id  varchar(64) NOT NULL,
    sample_code varchar(64) NOT NULL,
    ext         jsonb NOT NULL DEFAULT '{}',
    created_at  varchar(255) NOT NULL,
    PRIMARY KEY (id, created_at)  -- 复合主键包含分区键
) PARTITION BY RANGE (created_at);

CREATE TABLE samples_parted_2026_09 PARTITION OF samples_parted
    FOR VALUES FROM ('2026-09-01') TO ('2026-10-01');
CREATE TABLE samples_parted_2026_10 PARTITION OF samples_parted
    FOR VALUES FROM ('2026-10-01') TO ('2026-11-01');

-- 跨月样品：两行落在 9 月分区，两行落在 10 月分区
INSERT INTO samples_parted (id, receipt_id, sample_code, ext, created_at) VALUES
('S-ex01', 'R-ex01', 'YP2026-0901-01', '{"产地":"浙江"}',   '2026-09-15T02:00:00+00:00'),
('S-ex02', 'R-ex01', 'YP2026-0902-01', '{"采样点位":"2号口"}', '2026-09-28T01:30:00+00:00'),
('S-ex03', 'R-ex02', 'YP2026-1001-01', '{"批号":"B202610"}',  '2026-10-06T00:45:00+00:00'),
('S-ex04', 'R-ex02', 'YP2026-1002-01', '{"产地":"江苏"}',   '2026-10-20T03:15:00+00:00');

-- 验证落区：tableoid 是行所在物理分区的隐藏列，转 regclass 可读出分区名
SELECT tableoid::regclass, count(*)
FROM samples_parted
GROUP BY 1
ORDER BY 1;