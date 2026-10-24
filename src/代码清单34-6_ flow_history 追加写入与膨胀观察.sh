\c lab_mgmt

-- 追加一条流转记录：|| 拼接比 jsonb_set 路径替换更简洁，
-- 「追加到数组末尾」的场景没必要写路径表达式
-- 键名以仓内 FlowHistoryEntry 契约为准：action/from/to/operator/at 必填，
-- reason 可选；action 取值为 submit/return/withdraw（小写 wire 值，
-- 与第 35 章状态机的 FlowAction 口径一致）
-- （id 请替换成你库里真实的接样单主键）
UPDATE sample_receipts
SET flow_history = flow_history ||
    '{"action":"submit","from":"task_assignment","to":"data_entry","operator":"王工","at":"2026-09-26T10:30:00+00:00"}'::jsonb
WHERE id = 'R-5f0c1a2e-demo';

-- 验证追加生效：数组长度比追写前大 1
SELECT jsonb_array_length(flow_history)
FROM sample_receipts
WHERE id = 'R-5f0c1a2e-demo';

-- 死元组观察：追写后 n_dead_tup 上涨，autovacuum 跑过后回落
SELECT n_dead_tup, n_live_tup
FROM pg_stat_user_tables
WHERE relname = 'sample_receipts';