-- Active: 1796737363633@@127.0.0.1@3306@instagram

/*
SELECT column1, column2, ... FROM table_name;
*/
-- if i want to see all the rec from a table
SELECT * from posts

-- if i want to show specific columns
SELECT username,id,  caption, likes from posts

-- if i want to see all the posts of a single person
-- i would use 'where clause'
SELECT id, username, caption, likes from posts where username='om'

-- if i want to print only the unique rec
SELECT DISTINCT username from posts;

SELECT * from posts WHERE likes >= 22000;

SELECT * from posts WHERE username<>'om';

SELECT * from posts WHERE shares >= 200 and shares <= 350;
SELECT * from posts WHERE shares BETWEEN 200 and 300;

SELECT caption from posts where caption LIKE '%e';

SELECT username, caption, likes, category from posts where category='food' or category='tavel' or category='fitness';
SELECT username, caption, likes, category from posts where category in ('food', 'fitness', 'travel');


/*
ORDER BY Syntax
SELECT column1, column2, ...
FROM table_name
ORDER BY column1, column2, ... ASC|DESC;
*/
SELECT id, username, posted_at from posts ORDER BY posted_at DESC;

SELECT id, username, location from posts where location is not NULL;
SELECT * from posts;

/*
    Q1. Show only the username and caption of every post in the travel category.
    -> select username, caption from posts where category = 'travel';

    Q2. Find all posts with more than 10,000 likes that are not from the user om.
    -> select * from posts where username <> 'om' and likes > 10000;
    Q3. List every unique category in the table, sorted alphabetically.
    -> select DISTINCT category from posts ORDER BY category DESC;

    Q4. Show the username, caption and shares of posts with between 100 and 500 shares (inclusive), sorted by shares from highest to lowest.
    -> select username, caption, shares from posts where shares >= 100 and shares <= 500 order by shares DESC;

    -> select username, caption, shares from posts where shares between 100 and 500 order by shares DESC;

    Q5. Find posts whose caption starts with the letter "T" and that have no location (location is empty/NULL). Show id, username and caption.
    -> SELECT id, username, caption, location from posts where caption like 'T%' and location is null;
*/