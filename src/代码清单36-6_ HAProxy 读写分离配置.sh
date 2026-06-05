# 安装 HAProxy
sudo apt-get install haproxy

# 编辑 /etc/haproxy/haproxy.cfg
listen postgres_primary
    bind 0.0.0.0:5433
    mode tcp
    option tcp-check
    # 健康检查：尝试执行 SELECT 1
    tcp-check expect string "1"
    server primary 192.168.1.101:6432 check inter 5s rise 2 fall 3

listen postgres_replica
    bind 0.0.0.0:5434
    mode tcp
    option tcp-check
    balance roundrobin
    # 从库集群（Replica1 和 Replica2）
    server replica1 192.168.1.102:6432 check inter 5s rise 2 fall 3
    server replica2 192.168.1.103:6432 check inter 5s rise 2 fall 3

# 启用 HAProxy 并重启
sudo systemctl enable haproxy
sudo systemctl restart haproxy

# 验证 HAProxy 状态
sudo haproxy -c -f /etc/haproxy/haproxy.cfg