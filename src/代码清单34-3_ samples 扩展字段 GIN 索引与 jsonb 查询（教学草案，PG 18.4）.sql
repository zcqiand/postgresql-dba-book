-- 概念草案：教学示意，非仓内迁移文件

-- 默认算子类 jsonb_ops：@> 含义匹配与 ? 键存在性都支持
-- 备选 jsonb_path_ops：索引更小、@> 查询更快，但不支持 ? 键存在性。
-- 本系统「按属性名找样品」（如按采样点位）是真实诉求，故保留默认算子类
CREATE INDEX idx_samples_ext_gin ON samples USING GIN (ext);

-- 含义匹配：ext 里含 {"产地":"浙江"} 键值对的样品
SELECT sample_code FROM samples WHERE ext @> '{"产地":"浙江"}';

-- 键存在性：ext 里带「采样点位」这个键的样品，不关心值是什么
SELECT sample_code FROM samples WHERE ext ? '采样点位';