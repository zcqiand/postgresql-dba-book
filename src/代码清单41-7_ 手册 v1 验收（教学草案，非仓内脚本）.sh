# 教学草案：验收三连
$ /opt/ops/daily_check.sh ; echo "巡检退出码 $?"
$ psql -d identity_saas -c "SELECT change_type, executed_at IS NOT NULL AS closed FROM sop_change_log ORDER BY created_at DESC LIMIT 5;"
# 桌面推演：故障响应卡按时间轴念一遍，第五分钟能报出对账口径为合格