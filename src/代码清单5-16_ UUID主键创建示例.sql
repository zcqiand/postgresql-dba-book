-- UUID主键方式
CREATE TABLE products_uuid (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100)
);