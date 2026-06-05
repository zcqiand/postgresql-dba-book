
# 添加到 crontab：crontab -e
# 每天早上 9 点执行健康检查，报告发送到运维邮箱

# PostgreSQL 健康检查（每天 9:00）
0 9 * * * /opt/scripts/pg_health_check.sh | mail -s "PG-Health-$(date +\%Y\%m\%d)" ops@techtrade.com

# 备份验证（每天 10:00）
0 10 * * * psql -U postgres -c "SELECT pg_backup_start(), pg_backup_stop();" 2>&1 | mail -s "PG-Backup-$(date +\%Y\%m\%d)" ops@techtrade.com

# VACUUM 自动执行（每周日凌晨 2:00）
0 2 * * 0 psql -U postgres -c "VACUUM ANALYZE;" >> /var/log/pg_vacuum.log 2>&1

# 索引重建（每月第一个周日）
0 3 1-7 * 0 psql -U postgres -c "REINDEX DATABASE techtrade;" >> /var/log/pg_reindex.log 2>&1