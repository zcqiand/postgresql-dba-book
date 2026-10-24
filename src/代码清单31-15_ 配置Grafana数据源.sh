# 创建 datasources 配置
cat > datasources/prometheus.yml << 'EOF'
apiVersion: 1

datasources:
  - name: Prometheus
    type: prometheus
    access: server
    url: http://prometheus:9090
    isDefault: true
    editable: false
EOF