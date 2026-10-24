# 教学草案：非仓内脚本。第一级：物理基础备份，-X stream 把备份期间的 WAL 一并带走
$ pg_basebackup -h <主库地址> -U backup_user \
    -D /backup/identity_saas/base_$(date +%Y%m%d) -X stream -P
# 第二级：WAL 连续归档衔接两次基础备份之间的窗口。配置在 postgresql.conf：
# archive_mode = on；archive_command 教学示意用 cp 到本机归档目录，
# 生产口径交付到对象存储或异机（异地副本口径与 37-4 的 token_pub 同理）
$ psql -d identity_saas -c "SELECT archived_count, failed_count, last_archived_wal FROM pg_stat_archiver;"
-- 期望：archived_count 随写入增长，failed_count 稳定为 0（示意）