-- 查看当前值
SHOW work_mem;

-- 为复杂排序设置更大内存
SET work_mem = '64MB';
SELECT * FROM orders ORDER BY created_at DESC, id DESC;