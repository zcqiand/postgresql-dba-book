-- 1. 确认问题范围
SELECT COUNT(*) FROM orders WHERE update_time > '2026-06-04 10:00:00';

-- 2. 检查是否存在误修改的时间点记录
SELECT * FROM orders WHERE order_id BETWEEN 1001 AND 1010 LIMIT 5;