# DQL — Data Query Language

Reads data with `SELECT`. It never changes the data. Practice table: `posts` (from `posts_data.sql`).

```sql
SELECT column1, column2 FROM table_name WHERE condition ORDER BY column ASC|DESC;
```

## Basics
```sql
SELECT * FROM posts;                              -- all columns
SELECT username, caption, likes FROM posts;       -- specific columns
SELECT DISTINCT username FROM posts;              -- unique values only
```

## WHERE: filter rows
```sql
SELECT * FROM posts WHERE username = 'om';
SELECT * FROM posts WHERE likes >= 22000;
SELECT * FROM posts WHERE username <> 'om';       -- not equal (also !=)
```
Operators: `=  <>  !=  >  <  >=  <=`

## AND / OR / NOT
```sql
SELECT * FROM posts WHERE shares >= 200 AND shares <= 350;
SELECT * FROM posts WHERE category = 'food' OR category = 'fitness';
```

## BETWEEN (inclusive)
```sql
SELECT * FROM posts WHERE shares BETWEEN 200 AND 300;
```

## IN: shorter than many ORs
```sql
SELECT * FROM posts WHERE category IN ('food', 'fitness', 'travel');
```

## LIKE: pattern match
- `%` = any number of characters, `_` = exactly one character
```sql
SELECT caption FROM posts WHERE caption LIKE '%e';   -- ends with e
SELECT caption FROM posts WHERE caption LIKE 'T%';   -- starts with T
SELECT caption FROM posts WHERE caption LIKE '%day%';-- contains "day"
```

## NULL checks
`= NULL` never matches; use `IS NULL` / `IS NOT NULL`.
```sql
SELECT * FROM posts WHERE location IS NOT NULL;
```

## ORDER BY
```sql
SELECT id, username, posted_at FROM posts ORDER BY posted_at DESC;  -- default is ASC
```

## Practice
1. Username and caption of every travel post.
   `SELECT username, caption FROM posts WHERE category = 'travel';`
2. Posts with more than 10,000 likes, not from om.
   `SELECT * FROM posts WHERE username <> 'om' AND likes > 10000;`
3. Unique categories, A→Z.
   `SELECT DISTINCT category FROM posts ORDER BY category ASC;`
4. Posts with 100–500 shares, highest first.
   `SELECT username, caption, shares FROM posts WHERE shares BETWEEN 100 AND 500 ORDER BY shares DESC;`
5. Captions starting with "T" that have no location.
   `SELECT id, username, caption FROM posts WHERE caption LIKE 'T%' AND location IS NULL;`
