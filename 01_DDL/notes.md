# DDL — Data Definition Language

Defines and changes the **structure** of a database (databases, tables, columns). Changes are auto-committed.

| Command | Purpose |
|---|---|
| `CREATE` | Make a database/table |
| `ALTER` | Change a table's structure |
| `DROP` | Delete a database/table completely |
| `TRUNCATE` | Remove all rows, keep the structure |
| `RENAME` | Rename a table |

## Database
```sql
CREATE DATABASE instagram;   -- name must be unique
SHOW DATABASES;
USE instagram;
SHOW TABLES;
DROP DATABASE instagram;
```

## CREATE TABLE
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    bio TEXT,
    followers FLOAT,   -- 1000 => 1k, 200 => 0.2k
    followings FLOAT
);
```

### Common data types
- `INT`: whole numbers
- `FLOAT` / `DECIMAL(p,s)`: decimals
- `VARCHAR(n)`: variable-length text, up to n characters
- `TEXT`: long text
- `BOOLEAN`: TRUE/FALSE
- `DATE`, `DATETIME`: date/time

### Constraints
- `PRIMARY KEY`: unique and not null; identifies each row
- `NOT NULL`: value required
- `UNIQUE`: no duplicate values
- `DEFAULT x`: value used when none is given
- `AUTO_INCREMENT`: id increases automatically
- `FOREIGN KEY (col) REFERENCES t(col)`: links to another table

## ALTER TABLE
```sql
ALTER TABLE users ADD age INT;
ALTER TABLE users MODIFY bio VARCHAR(500);
ALTER TABLE users RENAME COLUMN name TO username;
ALTER TABLE users DROP COLUMN age;
```

## DROP vs TRUNCATE vs DELETE
| | DROP | TRUNCATE | DELETE (DML) |
|---|---|---|---|
| Removes | Table + data | All rows | Chosen rows (`WHERE`) |
| Structure kept | No | Yes | Yes |
| Can roll back | No | No | Yes (inside a transaction) |

```sql
TRUNCATE TABLE users;
DROP TABLE users;
RENAME TABLE users TO members;
```

## Comments
```sql
-- single line
/* multi
   line */
```
