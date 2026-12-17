-- liquibase formatted sql
-- changeset unittree-notification:update_db_unittree_notification-2.0.2-2.1.0.sql dbms:mariadb,mysql
-- preconditions onFail:MARK_RAN onError:WARN
ALTER TABLE unittree_unit_notification MODIFY email VARCHAR(1000) DEFAULT '' NOT NULL;

-- changeset unittree-notification:update_db_unittree_notification-2.0.2-2.1.0.sql-postgresql dbms:postgresql
-- preconditions onFail:MARK_RAN onError:WARN
-- PostgreSQL twin of the block above (ALTER TABLE ... MODIFY is MySQL / MariaDB only)
UPDATE unittree_unit_notification SET email = '' WHERE email IS NULL;
ALTER TABLE unittree_unit_notification ALTER COLUMN email TYPE VARCHAR(1000), ALTER COLUMN email SET DEFAULT '', ALTER COLUMN email SET NOT NULL;

-- changeset unittree-notification:update_db_unittree_notification-2.0.2-2.1.0.sql-hsqldb dbms:hsqldb
-- preconditions onFail:MARK_RAN onError:WARN
-- HSQLDB twin of the MySQL / MariaDB block (ALTER TABLE ... MODIFY is MySQL / MariaDB only)
UPDATE unittree_unit_notification SET email = '' WHERE email IS NULL;
ALTER TABLE unittree_unit_notification ALTER COLUMN email SET DATA TYPE VARCHAR(1000);
ALTER TABLE unittree_unit_notification ALTER COLUMN email SET DEFAULT '';
ALTER TABLE unittree_unit_notification ALTER COLUMN email SET NOT NULL;
