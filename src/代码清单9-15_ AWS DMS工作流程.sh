# 1. 创建复制实例
aws dms create-replication-instance     --replication-instance-identifier my-replication-instance     --replication-instance-class dms.t3.medium     --allocated-storage 50

# 2. 创建源端点（MySQL）
aws dms create-endpoint     --endpoint-identifier mysql-source     --endpoint-type source     --engine-name mysql     --mysql-settings '{"ServerName": "mysql.example.com", "Port": 3306, "DatabaseName": "techtrade", "Username": "admin", "Password": "yourpassword"}'

# 3. 创建目标端点（PostgreSQL）
aws dms create-endpoint     --endpoint-identifier pg-target     --endpoint-type target     --engine-name postgres     --postgres-settings '{"ServerName": "pg.example.com", "Port": 5432, "DatabaseName": "techtrade", "Username": "postgres", "Password": "yourpassword"}'

# 4. 创建迁移任务
aws dms create-replication-task     --replication-task-identifier my-migration-task     --source-endpoint-arn arn:aws:dms:us-east-1:123456789:endpoint:mysql-source     --target-endpoint-arn arn:aws:dms:us-east-1:123456789:endpoint:pg-target     --replication-instance-arn arn:aws:dms:us-east-1:123456789:rep:my-replication-instance     --migration-type full-load-and-cdc     --table-mappings file://table-mappings.json