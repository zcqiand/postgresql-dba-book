-- 插入商品数据
INSERT INTO products (name, price, stock, category) VALUES
    ('PostgreSQL权威指南（第4版）', 128.00, 50, '图书'),
    ('机械键盘 Cherry MX 红轴', 699.00, 30, '电脑外设'),
    ('USB-C 扩展坞 7合1', 189.50, 120, '电脑外设'),
    ('27英寸 4K 显示器', 2499.00, 15, '电脑硬件'),
    ('Python数据分析实战', 79.90, 200, '图书');

-- 插入用户数据
INSERT INTO users (username, email, role) VALUES
    ('zhangsan', 'zhangsan@example.com', 'customer'),
    ('lisi', 'lisi@example.com', 'vip'),
    ('admin_wang', 'admin@example.com', 'admin');