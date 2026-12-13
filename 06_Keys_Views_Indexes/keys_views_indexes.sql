-- Active: 1796737363633@@127.0.0.1@3306@instagram


/* =========================================================
   PART 1 : FOREIGN KEYS
   A foreign key links a column in one table to the
   PRIMARY KEY of another table.
   posts (parent)  <----  comments (child)
   ========================================================= */

-- every comment must belong to a post that really exists
CREATE TABLE comments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    username VARCHAR(50),
    comment_text VARCHAR(255),
    commented_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id)
        ON DELETE CASCADE      -- delete the post -> its comments go too
);

-- works: posts 7, 18 and 6 exist
INSERT INTO comments (post_id, username, comment_text) VALUES
(7, 'priya', 'Looks so peaceful!'),
(7, 'rahul', 'Chai > coffee'),
(18, 'om', 'Rishikesh is calling'),
(6, 'kavya', 'Which laptop is this?');

-- fails: post 999 does not exist
-- Error 1452: Cannot add or update a child row: a foreign key constraint fails
INSERT INTO comments (post_id, username, comment_text) VALUES (999, 'om', 'ghost comment');

SELECT * FROM comments;

-- ON DELETE CASCADE in action: delete post 7, its 2 comments vanish
DELETE FROM posts WHERE id = 7;
SELECT * FROM comments;

-- add a foreign key to a table that already exists
-- ALTER TABLE comments
--     ADD CONSTRAINT fk_comments_post FOREIGN KEY (post_id) REFERENCES posts(id);

-- see the constraint
SHOW CREATE TABLE comments;


/* =========================================================
   PART 2 : JOINS
   A join combines rows from two tables using a matching
   column: here comments.post_id = posts.id
   ========================================================= */

-- INNER JOIN: only rows that match in BOTH tables
-- (each comment next to the post it belongs to)
SELECT c.username AS commenter, c.comment_text, p.username AS post_owner, p.caption
FROM comments c
INNER JOIN posts p ON c.post_id = p.id;

-- LEFT JOIN: every post, with its comments if it has any
-- posts with no comments show NULL in the comment columns
SELECT p.id, p.username as post_owner, p.caption, c.username as commentor, c.comment_text
FROM posts p
LEFT JOIN comments c ON c.post_id = p.id
ORDER BY p.id;

-- LEFT JOIN + IS NULL: posts nobody has commented on yet
SELECT p.id, p.username, p.caption
FROM posts p
LEFT JOIN comments c ON c.post_id = p.id
WHERE c.id IS NULL;

-- RIGHT JOIN: same as the LEFT JOIN above, tables swapped
SELECT p.caption, c.username AS commenter, c.comment_text
FROM comments c
RIGHT JOIN posts p ON c.post_id = p.id;

-- JOIN + GROUP BY: how many comments each post got
SELECT p.id, p.caption, COUNT(c.id) AS total_comments
FROM posts p
LEFT JOIN comments c ON c.post_id = p.id
GROUP BY p.id, p.caption
ORDER BY total_comments DESC;

-- SELF JOIN: pairs of posts by the same user
SELECT a.username, a.caption AS post_1, b.caption AS post_2
FROM posts a
JOIN posts b ON a.username = b.username AND a.id < b.id;


/* =========================================================
   PART 3 : VIEWS
   A view is a saved SELECT query that behaves like a table.
   It stores the query, not the data.
   ========================================================= */

-- only the viral posts
CREATE VIEW viral_posts AS
SELECT id, username, caption, likes_count
FROM posts
WHERE likes_count > 20000;

-- use it like a table
SELECT * FROM viral_posts;

SELECT username, likes_count FROM viral_posts ORDER BY likes_count DESC;

-- a view can hide sensitive columns: share this instead of the full table
CREATE VIEW public_posts AS
SELECT id, username, caption, likes_count
FROM posts
WHERE likes_count > 20000;


-- change a view
CREATE OR REPLACE VIEW viral_posts AS
SELECT id, username, caption, likes_count, shares
FROM posts
WHERE likes_count > 25000;

-- list views
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- remove a view (the posts table is untouched)
DROP VIEW public_posts;


/* =========================================================
   PART 4 : INDEXES
   An index is like the index at the back of a book:
   MySQL jumps straight to the rows instead of scanning all.
   Faster SELECT, slightly slower INSERT/UPDATE/DELETE.
   ========================================================= */

-- without an index: type = ALL (full table scan)
EXPLAIN SELECT * FROM posts WHERE username = 'om';

CREATE INDEX idx_username ON posts(username);

-- with the index: type = ref, key = idx_username
EXPLAIN SELECT * FROM posts WHERE username = 'om';

-- composite index (column order matters: category first)
CREATE INDEX idx_category_likes ON posts(category, likes_count);
EXPLAIN SELECT * FROM posts WHERE category = 'tech' AND likes_count > 10000;

-- unique index: no two users can share an email
CREATE UNIQUE INDEX idx_unique_email ON users(email);

-- list indexes
SHOW INDEX FROM posts;

-- remove an index
DROP INDEX idx_username ON posts;
