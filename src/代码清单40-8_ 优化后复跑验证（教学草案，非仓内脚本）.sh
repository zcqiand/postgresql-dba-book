# 教学草案：tenant_member 上只有 user_id/tenant_id 两个索引，按 member_name 反查成员的
# 管理端查询走顺序扫（40-3 同款 EXPLAIN，定位条件换成 member_name 的变体，基线同样提前存档）。
# 补这一个索引，其余全部冻结：同脚本、同参数、同阈值表，只许换索引
$ psql -d identity_saas
CREATE INDEX CONCURRENTLY idx_tm_member_name ON tenant_member (member_name);
\q
$ pgbench -c 32 -j 8 -T 300 -f menus_load.sql identity_saas
# 判定：member_name 变体查询的计划与存档基线逐行对比，确认顺序扫转索引扫；
# 全量复跑汇总对照表40-1，确认局部优化未拖累整体（p95/TPS/错误率）