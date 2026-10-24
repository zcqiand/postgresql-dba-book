# TechTrade PostgreSQL 自动化运维 crontab
# 用法：crontab -e 后粘贴以下内容

# 环境变量（cron 环境不加载 .bashrc，必须显式设置）
SHELL=/bin/bash
PATH=/usr/local/bin:/usr/bin:/bin
PGHOST=10.0.1.10
PGPORT=5432

# 每日备份（02:00 执行）
0 2 * * * /opt/pg_scripts/pg_backup_daily.sh >> /var/log/pg_backup_daily.log 2>&1

# 健康检查（每5分钟）
*/5 * * * * /opt/pg_scripts/pg_health_check.sh

# 每周维护（周日凌晨 04:00）
0 4 * * 0 /opt/pg_scripts/pg_weekly_maint.sh

# WAL 归档目录清理（每天 06:00，保留7天归档）
0 6 * * * find /data/archives/wal -type f -mtime +7 -delete