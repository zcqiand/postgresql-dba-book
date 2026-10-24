EXPLAIN ANALYZE
SELECT product_id, product_name
FROM techtrade.products
WHERE extra_attributes @> '{"features": ["5G"]}';