# 创建仪表盘配置文件
cat > dashboards/techtarde.yml << 'EOF'
apiVersion: 1

providers:
  - name: 'TechTrade'
    folder: 'TechTrade'
    type: file
    options:
      path: /etc/grafana/provisioning/dashboards/techtarde
EOF