-- PostgreSQL风格：利用继承简化管理
CREATE ROLE base_read;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO base_read;

CREATE ROLE base_write;
GRANT base_read TO base_write;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO base_write;

CREATE ROLE developer;
GRANT base_write TO developer;