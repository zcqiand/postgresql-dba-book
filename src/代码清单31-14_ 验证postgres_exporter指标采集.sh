# 检查 postgres_exporter 是否正常采集
curl -s http://localhost:9187/metrics | grep -E '^pg_up|^pg_stat_database|^pg_stat_activity' | head -20

# 检查 Prometheus 是否抓取到数据
curl -s http://localhost:9090/api/v1/query?query=pg_up