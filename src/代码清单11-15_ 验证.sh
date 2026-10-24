sudo systemctl status pgbouncer
psql -h 127.0.0.1 -p 6432 -U postgres pgbouncer

pgbouncer=# SHOW POOLS;
pgbouncer=# SHOW STATS;