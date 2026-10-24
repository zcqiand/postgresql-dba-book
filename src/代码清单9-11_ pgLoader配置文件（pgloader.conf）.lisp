LOAD DATABASE
    FROM mysql://root:yourpassword@localhost:3306/techtrade_mysql
    INTO postgresql://postgres:yourpassword@localhost:5432/techtrade_pg

    WITH include drop, create tables, create indexes, foreign keys,
        terse, verbose

    -- 类型映射规则
    CAST TYPE datetime TO timestamp,
         TYPE bigint to bigint using zero-to-null,
         TYPE tinyint to smallint when smallint

    -- 字符集处理
    SET client_encoding TO 'utf8',
        session_replication TO 'replica',
        work_mem TO '144MB',
        maintenance_work_mem TO '512MB';