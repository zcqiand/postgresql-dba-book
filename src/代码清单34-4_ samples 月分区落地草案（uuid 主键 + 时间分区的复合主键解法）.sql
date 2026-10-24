-- 概念草案：教学示意，非仓内迁移文件

-- 错误写法（先看一眼，避免踩坑）：
-- CREATE TABLE samples (
--     id varchar(64) PRIMARY KEY,
--     -- PRIMARY KEY (id) 会报错：
--     -- unique constraint on partitioned table must include all partitioning columns
--     ...
-- ) PARTITION BY RANGE (created_at);

CREATE TABLE samples (
    id          varchar(64) NOT NULL,
    receipt_id  varchar(64) NOT NULL
                REFERENCES sample_receipts(id) ON DELETE CASCADE,
                -- 仓内真实语义（design-function-map B3）：删委托单即整单作废，
                -- 样品随单级联清理，不会留下孤儿样品行
    sample_code varchar(64) NOT NULL,
    sample_name varchar(255),
    ext         jsonb NOT NULL DEFAULT '{}',
    tenant_id   varchar(64) NOT NULL DEFAULT '',
    created_at  varchar(255) NOT NULL DEFAULT '',
    updated_at  varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (id, created_at)  -- PG 硬性要求（34.2 正文）
) PARTITION BY RANGE (created_at);

-- 分区键选型的如实说明：created_at 在仓内实体上是 varchar，存 ISO-8601 字符串。
-- 统一 UTC、统一格式的 ISO 字符串，字典序比较恰好等价于时间序，RANGE 分区因此可用；
-- 但这份等价是靠「写入端永远守规矩」的约定换来的，新建库更稳妥的选型是
-- timestamptz 分区键，把时间序的保证交给数据库的类型系统。

CREATE TABLE samples_2026_09 PARTITION OF samples
    FOR VALUES FROM ('2026-09-01') TO ('2026-10-01');
CREATE TABLE samples_2026_10 PARTITION OF samples
    FOR VALUES FROM ('2026-10-01') TO ('2026-11-01');
CREATE TABLE samples_2026_11 PARTITION OF samples
    FOR VALUES FROM ('2026-11-01') TO ('2026-12-01');

-- 分区数量要克制：分区过多会拉长每条查询的 planning 时间（第 29 章），
-- 月分区的滚动创建可交给 pg_partman 之类的工具自动化，别靠人肉月底建表