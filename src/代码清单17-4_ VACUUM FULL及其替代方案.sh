# ⚠️ 高风险操作：获取ACCESS EXCLUSIVE锁，阻塞所有操作
# 仅在维护窗口执行！
VACUUM FULL orders;

# PG 12+ 可以并行重建索引（不阻塞DML）
REINDEX INDEX CONCURRENTLY idx_orders_created_at;