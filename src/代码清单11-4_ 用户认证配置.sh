# 在 PostgreSQL 中生成 scram-sha-256 哈希
psql -U postgres -c "SELECT rolname, rolpassword FROM pg_authid WHERE rolname = 'techtarde_app'"