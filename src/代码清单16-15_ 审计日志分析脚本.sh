# 创建审计日志分析脚本
cat > /tmp/audit_report.sh << 'EOSCRIPT'
#!/bin/bash
# TechTrade 审计日志分析脚本
# 用途：按用户统计操作次数，按操作类型分类
# 前置条件：PostgreSQL 审计日志文件存在

LOG_DIR="/var/log/postgresql"
LOG_PATTERN="postgresql-18-*.log"

echo "===== TechTrade 审计日志分析报告 ====="
echo "报告时间：$(date '+%Y-%m-%d %H:%M:%S')"
echo ""

echo "--- 按操作类型统计 ---"
sudo grep "AUDIT: SESSION" ${LOG_DIR}/${LOG_PATTERN} 2>/dev/null | \
  awk -F',' '{print $4}' | sort | uniq -c | sort -rn

echo ""
echo "--- 按 SQL 命令标签统计（TOP 10）---"
sudo grep "AUDIT: SESSION" ${LOG_DIR}/${LOG_PATTERN} 2>/dev/null | \
  awk -F',' '{print $5}' | sort | uniq -c | sort -rn | head -10

echo ""
echo "--- 最近 24 小时审计事件总数 ---"
START_TIME=$(date -d '24 hours ago' '+%Y-%m-%d %H:%M:%S' 2>/dev/null || date -v-24H '+%Y-%m-%d %H:%M:%S')
sudo grep "AUDIT" ${LOG_DIR}/${LOG_PATTERN} 2>/dev/null | wc -l

echo ""
echo "===== 报告结束 ====="
EOSCRIPT

chmod +x /tmp/audit_report.sh
/tmp/audit_report.sh