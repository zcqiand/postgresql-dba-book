# 在项目目录创建监控配置
cd /path/to/techtarde
mkdir -p monitoring/{rules,dashboards,datasources,prometheus_data,grafana_data}

# 复制 docker-compose 文件
cp docker-compose-monitoring.yml monitoring/

# 启动监控栈
cd monitoring
docker-compose up -d

# 验证服务启动
docker ps | grep -E 'postgres_exporter|prometheus|grafana|alertmanager'