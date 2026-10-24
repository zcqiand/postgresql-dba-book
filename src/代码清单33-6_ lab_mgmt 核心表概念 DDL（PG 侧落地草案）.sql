-- 概念草案：字段为教学示意（与仓内实体字段对齐，非逐字清单）；
-- 枚举标签集合以仓内枚举 DTO 的 @JsonValue（ContractStatus/FlowStatus）与 shared schema.ts 为准

CREATE TABLE contracts (
    id            varchar(64)  PRIMARY KEY,      -- 应用层 uuid，非数据库生成
    contract_code varchar(64)  NOT NULL,
    client_unit   varchar(255) NOT NULL,
    project_name  varchar(255) NOT NULL,
    status        text         NOT NULL,         -- Converter 桥接 PG text，DB 层无枚举约束
    tenant_id     varchar(64)  NOT NULL DEFAULT '',
    created_at    varchar(255) NOT NULL DEFAULT '',
    updated_at    varchar(255) NOT NULL DEFAULT ''
    -- 教学示意：如需库层约束可补 CHECK (status IN ('active','archived'))
    -- 教学示意：仓内实体未声明唯一索引，DBA 建库时建议按业务语义补租户内编号唯一
    -- , CONSTRAINT uk_contracts_tenant_code UNIQUE (tenant_id, contract_code)
);

CREATE TABLE sample_receipts (
    id              varchar(64)  PRIMARY KEY,
    contract_id     varchar(64)  NOT NULL REFERENCES contracts(id),
    commission_code varchar(64)  NOT NULL,
    category_code   varchar(64)  NOT NULL,
    received_by     varchar(255) NOT NULL,
    -- ...（commission_date NOT NULL 及其余委托/样品来源字段略）
    judgment_basis  jsonb,                         -- 依据清单，仓内可空
    testing_basis   jsonb,
    test_parameters jsonb,
    flow_status     text         NOT NULL,         -- FlowStatusConverter 字符串互通，标签以仓内枚举 DTO @JsonValue 为准
    flow_history    jsonb         NOT NULL DEFAULT '[]',
    result          text         DEFAULT '',       -- EMPTY 语义即空串，Converter 直写 @JsonValue
    issued_at       timestamptz,                   -- 实体为 OffsetDateTime，唯一的时间戳类型列
    tenant_id       varchar(64)  NOT NULL DEFAULT '',
    created_at      varchar(255) NOT NULL DEFAULT '',
    updated_at      varchar(255) NOT NULL DEFAULT ''
    -- 教学示意：租户内委托编号唯一
    -- , CONSTRAINT uk_receipts_tenant_commission UNIQUE (tenant_id, commission_code)
);

CREATE TABLE samples (
    id          varchar(64) PRIMARY KEY,
    receipt_id  varchar(64) NOT NULL REFERENCES sample_receipts(id),
    sample_code varchar(64) NOT NULL,
    sample_name varchar(255),
    ext         jsonb NOT NULL DEFAULT '{}',       -- 长尾样品属性扩展位，查询走 ext->>'key'
    tenant_id   varchar(64) NOT NULL DEFAULT '',
    created_at  varchar(255) NOT NULL DEFAULT '',
    updated_at  varchar(255) NOT NULL DEFAULT ''
    -- 教学示意：租户内样品编号唯一
    -- , CONSTRAINT uk_samples_tenant_code UNIQUE (tenant_id, sample_code)
);

-- 能力字典两张父表（最小字段示意，完整字段见仓内对应实体）
CREATE TABLE inspection_objects (
    code varchar(64) PRIMARY KEY,
    name varchar(255) NOT NULL
);

CREATE TABLE inspection_parameters (
    code varchar(64) PRIMARY KEY,
    name varchar(255) NOT NULL
);

-- 检测对象与参数的多对多连接：两列外键即复合主键
CREATE TABLE inspection_object_parameters (
    inspection_object_code    varchar(64) NOT NULL,
    inspection_parameter_code varchar(64) NOT NULL,
    qualification_level       varchar(32) NOT NULL DEFAULT 'QUALIFIED',
    source_page               integer,
    remark                    varchar(255),
    created_at                varchar(255) NOT NULL DEFAULT '',
    updated_at                varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (inspection_object_code, inspection_parameter_code),
    FOREIGN KEY (inspection_object_code)
        REFERENCES inspection_objects(code) ON DELETE RESTRICT,
    FOREIGN KEY (inspection_parameter_code)
        REFERENCES inspection_parameters(code) ON DELETE RESTRICT
);

-- 外键列补索引：PG 不会自动为引用列建索引，缺了它级联删除与关联查询都是全表扫
CREATE INDEX idx_sample_receipts_contract_id ON sample_receipts(contract_id);
CREATE INDEX idx_samples_receipt_id          ON samples(receipt_id);