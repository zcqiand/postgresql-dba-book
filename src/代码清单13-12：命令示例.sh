#!/bin/bash
# backup_manager.sh - 备份管理脚本

set -e  # 遇错即停

# 配置
BACKUP_DIR="/backup/postgres"
PG_HOST="localhost"
PG_PORT="5432"
PG_USER="postgres"
DB_NAME="techtrade"
RETENTION_DAYS=7

# 日期标签
TIME_TAG=$(date +%%Y%%m%%d_%%H%%M%%S)

# 日志函数
log() {
    echo "[$(date +'%%Y-%%m-%%d %%H:%%M:%%S')] $1"
}

# 创建备份目录
mkdir -p ${BACKUP_DIR}/{base,logical,archive}

# 执行物理备份
log "开始物理备份..."
pg_basebackup -U ${PG_USER} -h ${PG_HOST} -p ${PG_PORT} \
    -D ${BACKUP_DIR}/base/${TIME_TAG} -Ft -z -P -v

# 执行逻辑备份
log "开始逻辑备份..."
pg_dump -U ${PG_USER} -h ${PG_HOST} -p ${PG_PORT} \
    -Fc -f ${BACKUP_DIR}/logical/${DB_NAME}_${TIME_TAG}.dump ${DB_NAME}

# 清理过期备份
log "清理过期备份（保留 ${RETENTION_DAYS} 天）..."
find ${BACKUP_DIR}/base -maxdepth 1 -type d -mtime +${RETENTION_DAYS} -exec rm -rf {} \;
find ${BACKUP_DIR}/logical -maxdepth 1 -type f -mtime +${RETENTION_DAYS} -delete

log "备份完成！"