# 创建告警规则目录
mkdir -p rules

# 写入告警规则文件
cat > rules/postgresql-alerts.yml << 'EOF'
groups:
  - name: postgresql
    rules:
      - alert: PostgreSQLDown
        expr: pg_up == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "PostgreSQL 实例不可用"
      - alert: PostgreSQLHighConnection
        expr: pg_stat_database_numbackends{instance="pg-primary"} > 80
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "PostgreSQL 连接数过高"
EOF

# 重启 Prometheus 加载规则
docker restart prometheus