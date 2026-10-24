# 查看最新的审计日志
# 注意：pgAudit 日志写入 PostgreSQL 标准日志通道，不是独立文件
sudo tail -20 /var/log/postgresql/postgresql-18-main.log

# 预期看到类似输出：
# LOG:  AUDIT: SESSION,1,1,DDL,CREATE TABLE,,,"CREATE TABLE audit_test (id int, name text);",<none>
# LOG:  AUDIT: SESSION,1,2,WRITE,INSERT,,,"INSERT INTO audit_test VALUES (1, 'test_audit');",<none>
# LOG:  AUDIT: SESSION,1,3,DDL,DROP TABLE,,,"DROP TABLE audit_test;",<none>