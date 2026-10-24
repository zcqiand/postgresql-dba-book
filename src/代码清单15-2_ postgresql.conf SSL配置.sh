# postgresql.conf 中的SSL相关参数
ssl = on                              # 启用SSL（默认off）
ssl_cert_file = '/etc/postgresql/18/main/ssl/server.crt'   # 服务器证书
ssl_key_file = '/etc/postgresql/18/main/ssl/server.key'    # 服务器私钥
ssl_min_protocol_version = 'TLSv1.2'  # 最低TLS版本（推荐1.2+）
ssl_prefer_server_ciphers = on        # 优先使用服务器端加密套件