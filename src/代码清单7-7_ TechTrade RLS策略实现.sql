-- ===================== 客服行级过滤 =====================
-- 启用RLS
ALTER TABLE techtrade.customers ENABLE ROW LEVEL SECURITY;

-- 策略：客服只能看分配给自己的客户
CREATE POLICY support_customer_policy
ON techtrade.customers
FOR SELECT
TO techtrade_support
USING (
    customer_id IN (
        SELECT customer_id
        FROM techtrade.support_customer_mapping
        WHERE support_user = current_user
    )
);

-- ===================== 财务行级过滤 =====================
-- 策略：财务只能看已付款的订单
CREATE POLICY finance_order_policy
ON techtrade.orders
FOR SELECT
TO techtrade_finance
USING (order_status IN ('paid', 'shipped', 'completed'));