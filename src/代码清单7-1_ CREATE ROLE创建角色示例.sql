-- 这两条语句在功能上等价
CREATE USER app_user WITH PASSWORD 'secret123';
CREATE ROLE app_user WITH LOGIN PASSWORD 'secret123';