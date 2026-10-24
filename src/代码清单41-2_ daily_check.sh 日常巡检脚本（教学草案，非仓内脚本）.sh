#!/bin/bash
# 教学草案：非仓内脚本。退出码约定：0 全过；2 复制延迟；3 连接水位；4 压测残留；
# 5 巡检本身无法执行（连不上库，检查不过与查不了是两回事，优先级最高）
PSQL="psql -d identity_saas -At -c"

# 检查一：复制延迟（双花窗口），阈值对齐表40-1 的 1 秒
LAG_BAD=$($PSQL "SELECT count(*) FROM pg_stat_replication WHERE replay_lag > interval '1 second';") || exit 5
if [ "$LAG_BAD" -ne 0 ]; then echo "FAIL replay_lag" ; exit 2 ; fi

# 检查二：连接水位，超过上限八成即异常
CONNS=$($PSQL "SELECT count(*) FROM pg_stat_activity;") || exit 5
MAXC=$($PSQL "SHOW max_connections;") || exit 5
if [ "$CONNS" -gt $(( MAXC * 8 / 10 )) ]; then echo "FAIL connections" ; exit 3 ; fi

# 检查三：压测残留（40 章探针租户未清即告警）
LEFT=$($PSQL "SELECT count(*) FROM tenant WHERE tenant_key = 'load_tenant';") || exit 5
if [ "$LEFT" -ne 0 ]; then echo "FAIL load_tenant 残留" ; exit 4 ; fi

echo "OK"
exit 0