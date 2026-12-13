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

-- works: post 1 exists
INSERT INTO comments (post_id, username, comment_text) VALUES
(1, 'priya', 'Looks so peaceful!'),
(1, 'rahul', 'Chai > coffee'),
(4, 'om', 'Goa is calling'),
(6, 'kavya', 'Which laptop is this?');

-- fails: post 999 does not exist
-- Error 1452: Cannot add or update a child row: a foreign key constraint fails
INSERT INTO comments (post_id, username, comment_text) VALUES (999, 'om', 'ghost comment');

SELECT * FROM comments;

-- ON DELETE CASCADE in action: delete post 1, its 2 comments vanish
DELETE FROM posts WHERE id = 1;
SELECT * FROM comments;

-- add a foreign key to a table that already exists
-- ALTER TABLE comments
--     ADD CONSTRAINT fk_comments_post FOREIGN KEY (post_id) REFERENCES posts(id);

-- see the constraint
SHOW CREATE TABLE comments;


/* =========================================================
   PART 2 : VIEWS
   A view is a saved SELECT query that behaves like a table.
   It stores the query, not the data.
   ========================================================= */

-- only the viral posts
CREATE VIEW viral_posts AS
SELECT id, username, caption, likes
FROM posts
WHERE likes > 20000;

-- use it like a table
SELECT * FROM viral_posts;
SELECT username, likes FROM viral_posts ORDER BY likes DESC;

-- a view can hide sensitive columns: share this instead of the full table
CREATE VIEW public_posts AS
SELECT username, caption, category
FROM posts
WHERE is_sponsored = FALSE;

-- change a view
CREATE OR REPLACE VIEW viral_posts AS
SELECT id, username, caption, likes, shares
FROM posts
WHERE likes > 25000;

-- list views
SHOW FULL TABLES WHERE Table_type = 'VIEW';

-- remove a view (the posts table is untouched)
DROP VIEW public_posts;


/* =========================================================
   PART 3 : INDEXES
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
CREATE INDEX idx_category_likes ON posts(category, likes);
EXPLAIN SELECT * FROM posts WHERE category = 'tech' AND likes > 10000;

-- unique index: no two users can share an email
CREATE UNIQUE INDEX idx_unique_email ON users(email);

-- list indexes
SHOW INDEX FROM posts;

-- remove an index
DROP INDEX idx_username ON posts;
