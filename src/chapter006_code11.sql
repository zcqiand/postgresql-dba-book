   -- 错误：价格存在 JSONB 里
   CREATE TABLE products (
       id BIGINT PRIMARY KEY,
       data JSONB  -- 包含 price, name, category 等固定字段
   );
   -- 正确：固定字段作为列
   CREATE TABLE products (
       id BIGINT PRIMARY KEY,
       price DECIMAL(12,2) NOT NULL,  -- 价格作为列
       name VARCHAR(200) NOT NULL,
       category_id BIGINT NOT NULL
   );