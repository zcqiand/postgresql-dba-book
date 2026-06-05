# Django 配置示例
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'techtarde',
        'USER': 'techtarde_app',
        'PASSWORD': '<your_password>',
        'HOST': 'pgbouncer-host',  # 指向 PgBouncer 服务器
        'PORT': '6432',           # PgBouncer 端口
    }
}