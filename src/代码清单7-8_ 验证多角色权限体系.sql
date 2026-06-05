-- 以运营角色登录，检查可写权限
SET ROLE TO techtrade_operator;
INSERT INTO techtrade.products (product_id, product_name, category_id, price, stock_count)
VALUES (9999, '测试商品', 1, 99.00, 10);

-- 以客服角色登录，检查行级过滤
SET ROLE TO techtrade_support;
SELECT COUNT(*) FROM techtrade.orders;