-- 教学草案：把应用层 compare-and-set 守卫下沉到 SQL 的对照写法（非仓内迁移）。
-- 仓内事实：守卫做在应用层，SampleReceiptService.transitionTo 里比较实体状态
-- （见代码清单35-6）；下面是同一守卫的 SQL 形态。
-- id 请替换成你库里真实的接样单主键。
-- 守卫更新：只有仍处于 data_entry 才允许推到 review
UPDATE sample_receipts
   SET flow_status = 'review', updated_at = now()
 WHERE id = 'R-flow-demo-01'
   AND flow_status = 'data_entry';
-- UPDATE 1：我赢了，状态由我推进；UPDATE 0：前置状态已被别人改走，本轮提交失败
-- 进阶：状态流转与业务数据放同一事务——缺一件就是半成品状态。
-- 业务背景（M03.F03→F05）：录入员改判检测结论后提交送审，两件事要么都发生、要么都不发生。
-- verdict 口径：自由字符串，取大写 PASS/FAIL
BEGIN;
UPDATE test_records
   SET verdict = 'PASS', updated_at = now()
 WHERE id = 'TR-demo-01' AND sample_id = 'R-flow-demo-01';    -- 第一步：改判结论
UPDATE sample_receipts
   SET flow_status = 'review', updated_at = now()
 WHERE id = 'R-flow-demo-01' AND flow_status = 'data_entry';  -- 第二步：提交送审
-- 判定：两条都是 UPDATE 1 才 COMMIT；
-- 状态那条是 UPDATE 0 就 ROLLBACK，改判随事务一并回滚，不留「改了结论却没送审」的中间态
COMMIT;