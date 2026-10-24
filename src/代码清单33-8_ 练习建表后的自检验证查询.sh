# 建表后自检：三张核心表逐个看结构
psql -U postgres -d lab_mgmt
\d contracts
\d samples
\d inspection_object_parameters

# 核对约束是否真的落在库上，而不是只存在于你的预期里
SELECT conrelid::regclass  AS table_name,
       conname             AS constraint_name,
       contype             AS constraint_type   -- p=主键, f=外键, u=唯一
FROM pg_constraint
WHERE conrelid IN ('contracts'::regclass, 'samples'::regclass,
                   'inspection_object_parameters'::regclass)
ORDER BY conrelid::regclass::text, contype;

# 确认外键列索引：代码清单33-6 建的 idx_samples_receipt_id 必须出现在这里
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename IN ('sample_receipts', 'samples');