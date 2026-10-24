-- 反例：IN 子查询（优化器可能选择先执行子查询再过滤）
SELECT o.order_id, o.total_amount
FROM orders o
WHERE o.customer_id IN (
    SELECT c.customer_id
    FROM customers c
    WHERE c.region = '华东'
);

-- 正例：改写为 JOIN（语义等价，优化器更容易选择 Hash Join）
SELECT o.order_id, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.region = '华东';