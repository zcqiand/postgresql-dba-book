# MySQL Flashback 恢复示例
mysqlbinlog --start-datetime="2026-06-04 09:45:00" \
            --stop-datetime="2026-06-04 09:50:00" \
            /var/lib/mysql/mysql-bin.000001 | mysql