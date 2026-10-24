# 创建仪表盘配置文件
cat > dashboards/lims_dashboard.yml << 'EOF'
apiVersion: 1

providers:
  - name: 'LIMS'
    folder: 'LIMS'
    type: file
    options:
      path: /etc/grafana/provisioning/dashboards/lims_dashboard
EOF