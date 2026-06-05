-- MySQL迁移方式（错误）
CREATE USER 'app_user'@'%' IDENTIFIED BY 'password';
GRANT SELECT, INSERT ON mydb.* TO 'app_user'@'%';

-- PostgreSQL正确方式
CREATE ROLE app_user WITH LOGIN PASSWORD 'password';
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO app_user;