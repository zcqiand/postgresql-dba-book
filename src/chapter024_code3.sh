# 错误做法：直接拷贝主节点的数据目录到备节点
scp -r /var/lib/postgresql/18/main/ standby:/var/lib/postgresql/18/main/