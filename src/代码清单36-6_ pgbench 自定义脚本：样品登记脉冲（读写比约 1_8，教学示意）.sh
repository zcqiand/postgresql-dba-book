# 教学示意（非仓内脚本）。四条口径先钉住：
# ① 本脚本模拟 33.2 的「早高峰脉冲：登记写 + 列表读」混合负载，读写比约 1:8
#    （读多写少画像）：每个事务掷两次骰子，op 掷中 1 走登记写，其余走列表读。
# ② 不模拟报告流转提交吞吐：transitionTo 是应用层比较后更新（第 35 章），
#    库层没有约束守卫，其吞吐不能按库层 CAS 口径预估——测了也不代表流转上限。
# ③ 压测前要关闭压测库 autovacuum（做法见 36.5 第一步）。
# ④ pgbench 内置 random() 只在 \set 表达式里求值，SQL 文本里写会被原样发给服务端
#    直接报错，所以骰子结果先落变量，SQL 里用 :rid 引用；R- 单号对应 36-7
#    预置进 sample_receipts 的压测父行，外键不会挂。
# 本清单只建脚本：目标库 lab_mgmt_load 到 36.5 第一步才创建，
# 开跑与参数解释都在 36-8，这里提前敲会报数据库不存在
$ cat > receipt_pulse.sql << 'EOF'
\set op random(1, 9)
\set rid random(1, 9999)
\if :op = 1
-- 登记写：id 由应用层生成的仓内事实，这里用 'S-' || md5(...) 模拟一段随机主键；
-- created_at/updated_at 在仓内是 varchar 存 ISO-8601 字符串（第 34 章已确立）
INSERT INTO samples (id, receipt_id, sample_code, sample_name, ext, tenant_id, created_at, updated_at)
VALUES ('S-' || md5(random()::text),
        'R-' || lpad(:rid::text, 6, '0'),
        'YP2026-' || lpad(:rid::text, 6, '0'),
        '压测样品', '{"产地":"浙江"}'::jsonb, 'tenant_demo',
        to_char(now() AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
        to_char(now() AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'));
\else
-- 列表读：按 receipt_id 过滤取 20 行，对应仓内 SampleRepository.filter 的读路径；
-- 单号落在 36-7 预置的父行范围内，命中行数随范围而定，压的正是「按单号走
-- 索引探查」这条列表读最常见的路径
SELECT id, sample_code, sample_name
FROM samples
WHERE receipt_id = 'R-' || lpad(:rid::text, 6, '0')
ORDER BY created_at DESC
LIMIT 20;
\endif
EOF