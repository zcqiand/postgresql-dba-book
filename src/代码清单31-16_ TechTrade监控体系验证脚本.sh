#!/bin/bash
# 监控验证脚本 - 验证 TechTrade 监控体系是否正常工作

echo "=== TechTrade 监控体系验证脚本 ==="

# 1. 检查 postgres_exporter
echo "[1/5] 检查 postgres_exporter..."
if curl -s http://localhost:9187/metrics | grep -q "^pg_up"; then
    echo "✓ postgres_exporter 运行正常"
else
    echo "✗ postgres_exporter 未正常采集指标"
fi

# 2. 检查 Prometheus 连接
echo "[2/5] 检查 Prometheus..."
if curl -s http://localhost:9090/api/v1/query?query=up | grep -q '"status":"success"'; then
    echo "✓ Prometheus 运行正常"
else
    echo "✗ Prometheus 查询失败"
fi

# 3. 检查 Grafana
echo "[3/5] 检查 Grafana..."
if curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 | grep -q "200"; then
    echo "✓ Grafana 运行正常"
else
    echo "✗ Grafana 未响应"
fi

# 4. 检查 AlertManager
echo "[4/5] 检查 AlertManager..."
if curl -s http://localhost:9093/api/v1/status | grep -q '"status":"success"'; then
    echo "✓ AlertManager 运行正常"
else
    echo "✗ AlertManager 未正常响应"
fi

# 5. 验证核心指标
echo "[5/5] 验证核心监控指标..."
PG_UP=$(curl -s http://localhost:9090/api/v1/query?query=pg_up | jq -r '.data.result[0].value[1]' 2>/dev/null)
if [ "$PG_UP" = "1" ]; then
    echo "✓ PostgreSQL 监控指标正常 (pg_up=1)"
else
    echo "✗ PostgreSQL 监控异常 (pg_up=$PG_UP)"
fi

echo ""
echo "=== 验证完成 ==="