
-- PostgreSQL：跳过已锁定的行，不等待
SELECT stock FROM products WHERE product_id = 1 FOR UPDATE SKIP LOCKED;

-- MySQL：立即失败，不等待
SELECT stock FROM products WHERE product_id = 1 FOR UPDATE NOWAIT;
-- 如果被锁定：ERROR 1205 (HY000): Lock wait timeout exceeded