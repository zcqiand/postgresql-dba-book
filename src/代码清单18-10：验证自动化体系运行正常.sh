# 1. 手动触发一次备份，验证脚本可执行
sudo -u postgres /opt/pg_scripts/pg_backup_daily.sh
echo "备份退出码: $?"

# 2. 检查备份文件是否生成
ls -lh /data/backups/daily/techtrade_*.custom

# 3. 验证备份可读性
LATEST_BACKUP=$(ls -t /data/backups/daily/techtrade_*.custom | head -1)
pg_restore --list "$LATEST_BACKUP" | head -5

# 4. 手动触发健康检查
sudo -u postgres /opt/pg_scripts/pg_health_check.sh
echo "健康检查退出码: $?"

# 5. 验证 crontab 是否正确加载
sudo -u postgres crontab -l

# 6. 检查脚本日志输出
tail -20 /var/log/pg_auto/backup.log
tail -20 /var/log/pg_auto/health.log