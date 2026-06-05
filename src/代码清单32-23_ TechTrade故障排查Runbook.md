# TechTrade 故障排查 Runbook

## 告警：数据库连接异常

### 第一响应（0-5分钟）
1. 查看 pg_stat_activity 确认连接状态
2. 如果 idle in transaction > 10，终止这些连接
3. 检查是否有长查询在运行

### 止血操作