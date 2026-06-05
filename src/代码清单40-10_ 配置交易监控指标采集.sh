# 40.5-b: 配置交易监控指标采集
# 在 postgres_exporter 中添加自定义查询

cat > /etc/postgres_exporter/queries-trade.sql <<'EOF'
# HELP trade_transactions_total Total number of trade transactions
# TYPE trade_transactions_total counter
trade_transactions_total{status="COMPLETED"} <%= :completed_count %>
trade_transactions_total{status="FAILED"} <%= :failed_count %>

# HELP trade_transaction_duration_seconds Transaction duration histogram
# TYPE trade_transaction_duration_seconds histogram
trade_transaction_duration_seconds_bucket{le="0.01"} <%= :duration_10ms %>
trade_transaction_duration_seconds_bucket{le="0.05"} <%= :duration_50ms %>
trade_transaction_duration_seconds_bucket{le="0.1"} <%= :duration_100ms %>
trade_transaction_duration_seconds_bucket{le="+Inf"} <%= :duration_total %>

# HELP trade_alerts_active Active trade alerts
# TYPE trade_alerts_active gauge
trade_alerts_active{alert_type="FAILED_TRADE_PATTERN"} <%= :failed_pattern_alerts %>
trade_alerts_active{alert_type="SLOW_QUERY"} <%= :slow_query_alerts %>
EOF

# 重启 postgres_exporter 使配置生效
sudo systemctl restart postgres_exporter