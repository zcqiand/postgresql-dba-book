# 典型的订单创建伪代码
def create_order(user_id, items):
    conn = get_connection()  # 从连接池获取
    try:
        conn.begin()
        # 扣减库存（短事务，毫秒级）
        conn.execute("UPDATE inventory SET stock = stock - %s WHERE id = %s", ...)
        # 创建订单记录
        order_id = conn.execute("INSERT INTO orders (...) VALUES (...) RETURNING id", ...)
        # 插入订单项
        conn.execute("INSERT INTO order_items (...) VALUES (... )", ...)
        conn.commit()
        return order_id
    except:
        conn.rollback()
        raise