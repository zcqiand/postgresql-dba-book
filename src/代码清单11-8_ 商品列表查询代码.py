# 商品列表查询
def list_products(category_id, page):
    conn = get_connection()
    products = conn.execute("""
        SELECT p.*, pi.image_url
        FROM products p
        LEFT JOIN product_images pi ON p.id = pi.product_id
        WHERE p.category_id = %s
        LIMIT 20 OFFSET %s
    """, (category_id, page * 20))
    return products