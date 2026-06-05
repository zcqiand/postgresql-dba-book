-- 1. 查看所有商品
SELECT * FROM products;

-- 2. 查询价格超过100元的商品
SELECT name, price, stock
FROM products
WHERE price > 100
ORDER BY price DESC;

-- 3. 统计各分类的商品数量和平均价格
SELECT
    category AS 分类,
    COUNT(*) AS 商品数量,
    ROUND(AVG(price), 2) AS 平均价格
FROM products
GROUP BY category
ORDER BY 商品数量 DESC;

-- 4. 查询库存最多的前3件商品
SELECT name, stock
FROM products
ORDER BY stock DESC
LIMIT 3;