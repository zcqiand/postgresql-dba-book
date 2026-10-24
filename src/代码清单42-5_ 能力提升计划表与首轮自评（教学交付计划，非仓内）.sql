-- 教学交付计划：个人成长档案表，非仓内表，可 DROP 可重建
CREATE TABLE IF NOT EXISTS dba_growth_plan (
  id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  dimension varchar(32) NOT NULL UNIQUE,
  book_level integer NOT NULL,
  self_level integer NOT NULL,
  target_level integer NOT NULL,
  evidence varchar(256) NOT NULL,
  quarter varchar(8) NOT NULL,
  reviewed_at timestamptz
);
-- 首轮自评：book_level 用第 33-41 章末句的实测值；self_level 按你自己的
-- 照敲能过程度填，示例取与实测同值；evidence 是整张表最贵的一列
INSERT INTO dba_growth_plan (dimension, book_level, self_level, target_level, evidence, quarter) VALUES
  ('架构设计',   1, 1, 2, '独立完成一个陌生系统的选型文档', '2026Q4'),
  ('高并发',     1, 1, 2, '一次有前后对比数字的索引优化', '2026Q4'),
  ('事务一致性', 1, 1, 2, '一次并发缺陷的复现与修复记录', '2026Q4'),
  ('交付部署',   2, 2, 3, '一次从压测到监控到验收的完整交付', '2027Q1'),
  ('容灾架构',   1, 1, 2, '一份带 RPO/RTO 推导的双中心设计', '2026Q4'),
  ('数据安全',   2, 2, 3, '一次通过合规检查的审计与加密落地', '2027Q1'),
  ('数据一致性', 2, 2, 3, '一次跨中心复制中断的实战处置', '2027Q2'),
  ('压测演练',   2, 2, 3, '一次从阈值表到归档报告的全链路压测', '2027Q2'),
  ('运维自动化', 3, 3, 4, '一次跨团队的 SOP 评审与推广', '2027Q3');