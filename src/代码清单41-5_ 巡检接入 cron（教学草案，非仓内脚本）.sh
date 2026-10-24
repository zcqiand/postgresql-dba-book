# 教学草案：Ubuntu 24.04 口径。脚本先归位再进 crontab
$ sudo install -m 755 daily_check.sh /opt/ops/daily_check.sh
$ crontab -e
# 追加一行（每 10 分钟一次，非零退出码打进 syslog，告警钩子认这个）：
# */10 * * * * /opt/ops/daily_check.sh >> /var/log/identity_check.log 2>&1 || logger -t sop_check "巡检异常，退出码 $?"