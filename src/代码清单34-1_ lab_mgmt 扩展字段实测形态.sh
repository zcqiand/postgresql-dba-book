-- 接手者确认 ext / flow_history 实际形状的第一步：
-- 先看列定义，再各抽几行看数据
\c lab_mgmt
\d samples
SELECT sample_code, ext FROM samples LIMIT 3;
SELECT id, flow_status, flow_history FROM sample_receipts LIMIT 2;