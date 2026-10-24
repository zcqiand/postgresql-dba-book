DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'techtarde',
        'USER': 'techtarde_app',
        'PASSWORD': '<your_password>',
        'HOST': 'pgbouncer-host',  # 指向 PgBouncer
        'PORT': '6432',
    }
}