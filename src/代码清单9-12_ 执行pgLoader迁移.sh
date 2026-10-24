# 执行迁移（使用配置文件）
pgloader pgloader.conf

# 执行迁移（使用命令行参数，简化的迁移）
pgloader mysql://root:yourpassword@localhost:3306/techtrade_mysql \
          postgresql://postgres:yourpassword@localhost:5432/techtrade_pg

# 预览迁移SQL（不实际执行）
pgloader mysql://root:yourpassword@localhost:3306/techtrade_mysql \
          postgresql://postgres:yourpassword@localhost:5432/techtrade_pg \
          BEFORE LOAD DO pgloader.pgloader_test_serialize();