# DCL — Data Control Language

Controls **who can access** what in the database.

| Command | Purpose |
|---|---|
| `GRANT` | Give permissions |
| `REVOKE` | Take permissions away |

## Create a user (MySQL)
```sql
CREATE USER 'om'@'localhost' IDENTIFIED BY 'password123';
```

## GRANT
```sql
GRANT SELECT ON instagram.posts TO 'om'@'localhost';           -- read one table
GRANT SELECT, INSERT, UPDATE ON instagram.* TO 'om'@'localhost'; -- whole database
GRANT ALL PRIVILEGES ON instagram.* TO 'om'@'localhost';
```

## REVOKE
```sql
REVOKE INSERT, UPDATE ON instagram.* FROM 'om'@'localhost';
REVOKE ALL PRIVILEGES ON instagram.* FROM 'om'@'localhost';
```

## Check / remove
```sql
SHOW GRANTS FOR 'om'@'localhost';
DROP USER 'om'@'localhost';
```

Common privileges: `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `CREATE`, `DROP`, `ALTER`, `ALL PRIVILEGES`.

> Principle of least privilege: give each user only the access they need.
