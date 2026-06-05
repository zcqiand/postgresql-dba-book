# 1. 创建数据卷（命名卷，Docker 自动管理路径）
docker volume create pg18_data

# 2. 启动 PostgreSQL 18 容器
#    <你的密码> 务必替换为生产强度密码，PG 镜像在密码为空时拒绝启动
docker run -d \
    --name pg18 \
    -e POSTGRES_PASSWORD=<你的密码> \
    -p 5432:5432 \
    -v pg18_data:/var/lib/postgresql/data \
    postgres:18

# 3. 查看容器启动日志
docker logs -f pg18

# 4. 进入容器内 psql 验证连接
docker exec -it pg18 psql -U postgres -h localhost -d postgres -c "SELECT version();"

# 5. 验证数据持久化：停止并删除容器，卷依然存在
docker stop pg18
docker rm pg18
# 重新启动同名容器并挂载同一卷，数据不丢失
docker run -d --name pg18 -e POSTGRES_PASSWORD=<你的密码> \
    -p 5432:5432 -v pg18_data:/var/lib/postgresql/data postgres:18