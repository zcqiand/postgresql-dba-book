LOAD DATABASE
    FROM mysql://root:yourpassword@localhost:3306/techtrade_mysql
    INTO postgresql://postgres:yourpassword@localhost:5432/techtrade_pg

    WITH include drop, create tables, create indexes, foreign keys,
         truncate, terse, verbose

    CAST TYPE datetime TO timestamp USING datetime-to-timestamp,
         TYPE tinyint to smallint,
         TYPE decimal to numeric using decimal-to-numeric,
         TYPE varchar to varchar using sanitize-to-text

    SET client_encoding TO 'utf8',
        session_replication TO 'replica',
        work_mem TO '144MB',
        maintenance_work_mem TO '512MB',
        search_path TO 'public';