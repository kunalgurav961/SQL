# Foreign Keys, Views & Indexes

## Foreign Key
A **foreign key** is a column that points to the `PRIMARY KEY` of another table. It stops "orphan" rows: you can't add a comment to a post that doesn't exist.

```sql
CREATE TABLE comments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    comment_text VARCHAR(255),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
);
```

| Term | Meaning |
|---|---|
| Parent table | The table being referenced (`posts`) |
| Child table | The table holding the foreign key (`comments`) |
| `ON DELETE CASCADE` | Deleting a parent row deletes its child rows |
| `ON DELETE SET NULL` | Child column becomes `NULL` |
| `ON DELETE RESTRICT` (default) | Parent can't be deleted while children exist |

Add to an existing table:
```sql
ALTER TABLE comments
    ADD CONSTRAINT fk_comments_post FOREIGN KEY (post_id) REFERENCES posts(id);
```

## View
A **view** is a saved `SELECT` that you query like a table. It stores the query, not the data, so it always shows current rows.

```sql
CREATE VIEW viral_posts AS
SELECT id, username, likes FROM posts WHERE likes > 20000;

SELECT * FROM viral_posts;
CREATE OR REPLACE VIEW viral_posts AS ...;   -- change it
DROP VIEW viral_posts;                       -- remove it
```

Use views to:
- reuse a long query by name
- hide columns or rows from some users (pair with `GRANT`)

## Index
An **index** lets MySQL find rows without scanning the whole table, like a book's index.

```sql
CREATE INDEX idx_username ON posts(username);
CREATE INDEX idx_category_likes ON posts(category, likes);  -- composite
CREATE UNIQUE INDEX idx_unique_email ON users(email);       -- no duplicates
SHOW INDEX FROM posts;
DROP INDEX idx_username ON posts;
```

Check if a query uses it with `EXPLAIN`:
- `type = ALL` → full table scan (no index used)
- `type = ref` / `range`, `key = idx_...` → index used

| Pros | Cons |
|---|---|
| Faster `SELECT`, `WHERE`, `JOIN`, `ORDER BY` | Slower `INSERT` / `UPDATE` / `DELETE` |
| | Takes extra disk space |

`PRIMARY KEY` and `UNIQUE` columns get an index automatically.
