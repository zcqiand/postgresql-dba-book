# 教学草案：非仓内脚本。第一步：把 38-6 的基础备份复制成恢复目录（cp -a 保留权限）
$ mkdir -p /backup/identity_saas/restore_test
$ cp -a /backup/identity_saas/base_20260926/. /backup/identity_saas/restore_test/
# 第二步：告知归档 WAL 的取回路径（PITR 最小形态），并放恢复标记文件
$ echo "restore_command = 'cp /backup/identity_saas/wal/%f %p'" \
    >> /backup/identity_saas/restore_test/postgresql.conf
$ touch /backup/identity_saas/restore_test/recovery.signal
# 第三步：起临时实例，先恢复基础备份，再自动追放归档目录里的 WAL
$ pg_ctl -D /backup/identity_saas/restore_test -o "-p 5433" -l /tmp/restore_test.log start
$ psql -p 5433 -d identity_saas -c "SELECT count(*) FROM sys_user;"
-- 期望：与主库一致（示意）。快照时点与主库现状的差异，由追放 WAL 补齐
$ psql -p 5433 -d identity_saas -c "SELECT pg_is_in_recovery();"
-- 期望：f（WAL 追放完成，恢复自动结束，recovery.signal 被移除）
$ pg_ctl -D /backup/identity_saas/restore_test stop