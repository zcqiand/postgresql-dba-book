# 切换到 postgres 用户
sudo -u postgres crontab -e

# 粘贴以下内容：

# ========= TechTrade PostgreSQL 自动化运维 =========
SHELL=/bin/bash
PATH=/usr/pgsql-18/bin:/usr/local/bin:/usr/bin:/bin
MAILTO=dba-team@example.com

# ---------- 每日备份（02:00） ----------
0 2 * * * /opt/pg_scripts/pg_backup_daily.sh >> /var/log/pg_auto/backup.log 2>&1

# ---------- 健康检查（每5分钟） ----------
*/5 * * * * /opt/pg_scripts/pg_health_check.sh >> /var/log/pg_auto/health.log 2>&1

# ---------- 每周维护（周日凌晨 04:00） ----------
0 4 * * 0 /opt/pg_scripts/pg_weekly_maint.sh >> /var/log/pg_auto/maint.log 2>&1

# ---------- 日志轮转（每月1号清理超过30天的脚本日志） ----------
0 0 1 * * find /var/log/pg_auto -name "*.log" -mtime +30 -delete
# ===================================================