-- 会话级修改（仅当前连接有效）
SET work_mem = '64MB';

-- 重置为默认值
RESET work_mem;

-- 查看所有修改过的参数
SHOW ALL;