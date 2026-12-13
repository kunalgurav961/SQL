# TCL — Transaction Control Language

A **transaction** is a group of statements that runs as one unit: either all of them succeed or none do. TCL applies to DML (`INSERT`, `UPDATE`, `DELETE`). DDL auto-commits and cannot be rolled back.

| Command | Purpose |
|---|---|
| `START TRANSACTION` / `BEGIN` | Start a transaction |
| `COMMIT` | Save changes permanently |
| `ROLLBACK` | Undo changes since the start (or since a savepoint) |
| `SAVEPOINT name` | Mark a point to roll back to |

## Example: transfer followers
```sql
START TRANSACTION;
UPDATE users SET followers = followers - 1 WHERE id = 1;
UPDATE users SET followers = followers + 1 WHERE id = 2;
COMMIT;      -- both saved
-- or ROLLBACK;  -- both undone
```

## SAVEPOINT
```sql
START TRANSACTION;
INSERT INTO users (id, name) VALUES (10, 'a');
SAVEPOINT s1;
INSERT INTO users (id, name) VALUES (11, 'b');
ROLLBACK TO s1;   -- undoes only 'b'
COMMIT;           -- saves 'a'
```

## Autocommit
MySQL commits each statement automatically unless a transaction is open.
```sql
SET autocommit = 0;   -- turn off
SET autocommit = 1;   -- turn on
```

## ACID
- **Atomicity**: all or nothing
- **Consistency**: data stays valid
- **Isolation**: transactions don't interfere with each other
- **Durability**: committed data survives a crash
