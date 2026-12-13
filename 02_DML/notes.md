# DML — Data Manipulation Language

Changes the **data** inside tables. Can be rolled back inside a transaction.

| Command | Purpose |
|---|---|
| `INSERT` | Add rows |
| `UPDATE` | Change existing rows |
| `DELETE` | Remove rows |

## INSERT
```sql
-- one row
INSERT INTO users (id, name, email) VALUES (1, 'om', 'om@gmail.com');

-- many rows
INSERT INTO users (id, name, email, bio, followers, followings) VALUES
(2, 'priya', 'priya@gmail.com', 'beauty', 15.4, 300),
(3, 'rahul', 'rahul@gmail.com', 'fitness', 8.7, 120);
```
- Values must match the column order.
- Columns you leave out get their `DEFAULT` value or NULL (`AUTO_INCREMENT` ids fill in automatically).

## UPDATE
```sql
UPDATE users SET bio = 'Food lover' WHERE id = 1;
UPDATE posts SET likes = likes + 100 WHERE username = 'om';
```
⚠️ Without `WHERE`, **every row** is updated.

## DELETE
```sql
DELETE FROM users WHERE id = 3;
DELETE FROM posts WHERE likes < 1000;
```
⚠️ Without `WHERE`, **every row** is deleted.

> Safe habit: run a `SELECT` with the same `WHERE` first, then `UPDATE`/`DELETE`.
