-- Active: 1796737363633@@127.0.0.1@3306@instagram


SHOW TABLES;

select * from posts;

-- rename a col
ALTER table posts RENAME COLUMN likes to likes_count;
alter table posts ADD demo VARCHAr(355);

alter TABLE posts MODIFY demo INT;

ALTER TABLE POSTS DROP COLUMN DEMO;

TRUNCATE Table `POSTS`;

drop Table users;
drop DATABASE hello;

show DATABASES;

delete from `POSTS` WHERE id BETWEEN 1 and 5;