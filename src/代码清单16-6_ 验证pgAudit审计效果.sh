sudo -u postgres psql << 'EOF'
-- 创建测试表验证审计
CREATE TABLE audit_test (id int, name text);
INSERT INTO audit_test VALUES (1, 'test_audit');
DROP TABLE audit_test;
EOF