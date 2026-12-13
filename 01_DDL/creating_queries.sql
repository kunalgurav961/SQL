-- Active: 1796737363633@@127.0.0.1@3306@instagram

-- single line
/*
* database name should be unique!
*/
create DATABASE instagram;

show DATABASES;
show tables;

-- create table
create table users(
    -- columnName dataType
    id int PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    bio TEXT,
    followers FLOAT,
    followings FLOAT
);

-- insert data
INSERT INTO users (id, name, email, bio, followers, followings) VALUES 
(2, 'om', 'om@gmail.com', 'alksdjflajsdf', 0.1, 3),
(3, 'om', 'om@gmail.com', 'alksdjflajsdf', 0.1, 3)
;

/*
    1000 ==> 1k
    2000 ==> 2k
    200  ==> 0.2k
*/

-- to retrive the data from table use select query
SELECT * from users;