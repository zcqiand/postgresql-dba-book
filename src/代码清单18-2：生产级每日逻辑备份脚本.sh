#!/bin/bash
# 文件：/opt/pg_scripts/pg_backup_daily.sh
# 功能：TechTrade 每日逻辑备份 + 保留策略 + 完整性验证
# 用法：由 crontab 每天 02:00 自动执行

set -euo pipefail

# ====== 配置区 ======
PGHOST="10.0.1.10"
PGPORT="5432"
PGUSER="dba_backup"
DATABASE="techtrade"
BACKUP_DIR="/data/backups/daily"
RETENTION_DAYS=7
LOG_FILE="/var/log/pg_backup_daily.log"
# =====================

# 日志函数
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

# 错误处理函数
error_exit() {
    log "FATAL: $1"
    # 发送告警（替换为你的告警渠道）
    echo "备份失败: $1" | mail -s "TechTrade 备份告警" dba-team@example.com
    exit 1
}

# 创建备份目录
mkdir -p "$BACKUP_DIR" || error_exit "无法创建备份目录 $BACKUP_DIR"

# 生成备份文件名（含时间戳）
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="${BACKUP_DIR}/${DATABASE}_${TIMESTAMP}.custom"

log "开始备份 $DATABASE -> $BACKUP_FILE"

# 执行备份（自定义格式，支持并行恢复）
if ! pg_dump \
    -h "$PGHOST" \
    -p "$PGPORT" \
    -U "$PGUSER" \
    -d "$DATABASE" \
    --format=custom \
    --verbose \
    --file="$BACKUP_FILE" 2>>"$LOG_FILE"; then
    error_exit "pg_dump 执行失败"
fi

# 验证备份完整性：检查文件大小和非空
BACKUP_SIZE=$(stat -c%s "$BACKUP_FILE" 2>/dev/null || stat -f%z "$BACKUP_FILE")
if [ "$BACKUP_SIZE" -lt 1024 ]; then
    rm -f "$BACKUP_FILE"
    error_exit "备份文件异常小（${BACKUP_SIZE}字节），可能损坏"
fi

# 使用 pg_restore --list 验证备份可读性
if ! pg_restore --list "$BACKUP_FILE" > /dev/null 2>&1; then
    rm -f "$BACKUP_FILE"
    error_exit "备份文件无法被 pg_restore 解析，可能损坏"
fi

log "备份成功，文件大小: $((BACKUP_SIZE / 1024 / 1024))MB"

# 清理过期备份（保留最近 N 天）
DELETED_COUNT=$(find "$BACKUP_DIR" -name "${DATABASE}_*.custom" \
    -mtime +"$RETENTION_DAYS" -delete -print | wc -l)
log "清理过期备份: ${DELETED_COUNT} 个文件"

log "备份流程完成"