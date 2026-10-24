#!/bin/bash
# 生产级 Shell 脚本模板——所有 PG 运维脚本的基础骨架

set -euo pipefail
# set -e：任何命令失败立即退出
# set -u：引用未定义变量时退出
# set -o pipefail：管道中任一命令失败，整个管道失败

# 通用配置
SCRIPT_NAME=$(basename "$0")
LOG_FILE="/var/log/${SCRIPT_NAME%.sh}.log"
LOCK_FILE="/tmp/${SCRIPT_NAME%.sh}.lock"
TIMEOUT_SECONDS=300

# ====== 日志函数 ======
log()  { echo "[$(date '+%Y-%m-%d %H:%M:%S')] [INFO]  $*" | tee -a "$LOG_FILE"; }
warn() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] [WARN]  $*" | tee -a "$LOG_FILE"; }
die()  { echo "[$(date '+%Y-%m-%d %H:%M:%S')] [FATAL] $*" | tee -a "$LOG_FILE"; exit 1; }

# ====== 防止并发执行 ======
if [ -f "$LOCK_FILE" ]; then
    PID=$(cat "$LOCK_FILE")
    if kill -0 "$PID" 2>/dev/null; then
        die "脚本已在运行 (PID=$PID)"
    fi
    warn "清理过期的锁文件 (PID=$PID 已不存在)"
fi
echo $$ > "$LOCK_FILE"
trap 'rm -f "$LOCK_FILE"' EXIT

# ====== 超时保护 ======
timeout "$TIMEOUT_SECONDS" bash -c '
    # 在这里放置实际的业务逻辑
    echo "执行数据库操作..."
' || die "脚本执行超时（${TIMEOUT_SECONDS}秒）"

log "脚本执行完成"