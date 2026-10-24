-- 教学交付计划：每季度跑一次，gap 排出下一步的优先级
SELECT dimension, quarter, target_level - self_level AS gap, evidence
  FROM dba_growth_plan
 ORDER BY gap DESC, dimension;
-- 复盘通过才升级：证据齐了行数才动，一条更新就是一个季度的账；
-- 受影响 1 行才算升级完成，0 行说明证据未齐，这与第 35 章
-- 条件更新按受影响行数判胜负是同一个思想
UPDATE dba_growth_plan
   SET self_level = self_level + 1, reviewed_at = now()
 WHERE dimension = '高并发'
   AND target_level > self_level
   AND reviewed_at IS NULL;