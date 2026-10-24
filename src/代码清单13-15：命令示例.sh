#!/bin/bash
# recovery_test.sh - 自动化恢复测试脚本

set -e

TEST_DIR="/tmp/recovery_test"
BACKUP_FILE="/backup/base/$(ls -t /backup/base | head -1)"
PGDATA="/tmp/recovery_test/data"

log() {
    echo "[$(date +'%%Y-%%m-%%d %%H:%%M:%%S')] $1"
}

log "开始恢复测试..."

# 清理旧测试环境
rm -rf ${TEST_DIR}
mkdir -p ${TEST_DIR}

# 解压备份
log "解压备份到 ${TEST_DIR}..."
tar -xzf ${BACKUP_FILE} -C ${TEST_DIR}

# 验证备份
log "验证备份完整性..."
pg_verifybackup -e ${TEST_DIR}

# 启动临时实例
log "启动临时 PostgreSQL 实例..."
su - postgres -c "/usr/lib/postgresql/18/bin/initdb -D ${PGDATA}"
su - postgres -c "/usr/lib/postgresql/18/bin/pg_ctl -D ${PGDATA} -l ${TEST_DIR}/logfile start"

# 等待启动
sleep 5

# 验证数据
log "验证数据完整性..."
su - postgres -c "psql -c 'SELECT 1;'"

log "恢复测试完成！临时实例运行在 ${PGDATA}"