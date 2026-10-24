-- 为orders表启用RLS
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- 创建策略：用户只能看到自己的订单
CREATE POLICY orders_own_rows ON orders
    FOR SELECT
    USING (customer_id = current_user);

-- 为表所有者禁用RLS检查
ALTER TABLE orders FORCE ROW LEVEL SECURITY;