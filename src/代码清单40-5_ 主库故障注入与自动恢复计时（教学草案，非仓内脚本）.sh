# 教学草案：仅限自有教学环境。注入：主库进程停止；预期：Patroni 失败检测超时后
# 自动提升 dc2_sync（FIRST 列表第二候选转正，第 39 章修正口径），仲裁站点只投票不接管
$ pg_ctl -D /pgdata/identity_saas stop -m fast
$ patronictl -c /etc/patroni.yml list
# 成功标准（开跑前写死）：RTO 为应用侧探活恢复的墙钟差，实测后归档；
# RPO 用 37-7 的三条对账裁决，全过即零丢失
$ psql -d identity_saas
\o failover_drill.txt
SELECT clock_timestamp() AS recovered_at;
\o
# 老主库重新 start 回归为备库，集群回到 37-2 拓扑