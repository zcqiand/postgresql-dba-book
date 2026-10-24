# 验证备份完整性（检查表空间映射、校验和等）
pg_verifybackup -e /backup/base/20250604_020000

# 输出示例：
# verifying backup of /var/lib/postgresql/18/main
# backup consists of 3 tablespaces
# checking for lost files during backup copy
# checking for damage in copied files
# backup verification complete