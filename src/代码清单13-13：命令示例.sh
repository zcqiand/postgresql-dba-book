chmod +x /usr/local/bin/backup_manager.sh
echo "0 2 * * * /usr/local/bin/backup_manager.sh >> /var/log/backup.log 2>&1" | crontab -