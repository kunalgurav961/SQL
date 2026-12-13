-- Active: 1796737363633@@127.0.0.1@3306@instagram


-- create a user
CREATE USER 'pratham' @'localhost' IDENTIFIED BY 'password123';

SELECT * FROM mysql.user;

GRANT SELECT on instagram.`POSTS` to 'pratham'@'localhost';

SHOW GRANTS FOR 'pratham' @'localhost';

REVOKE insert, select on instagram.`POSTS` from 'pratham'@'localhost'