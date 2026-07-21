```docker run --name postgres-db -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres```


```docker exec -it postgres-db psql -U postgres```

```psql -U postgres -d postgres -f part1/01_first_database.sql```

```psql -U postgres -d postgresql_part1 -f part1/02_first_schema.sql```

```
psql -U postgres -d postgresql_part1                            
Password for user postgres: 

psql (18.4)
WARNING: Console code page (437) differs from Windows code page (1252)
         8-bit characters might not work correctly. See psql reference
         page "Notes for Windows users" for details.
Type "help" for help.

postgresql_part1=# \dt
Did not find any tables.
postgresql_part1=# \dt basics.*
            List of tables                                                                                 
 Schema |   Name   | Type  |  Owner   
--------+----------+-------+----------
 basics | students | table | postgres
(1 row)

SELECT * FROM basics.students;
 id |    name     |          email          | age |         created_at                                                                         
----+-------------+-------------------------+-----+----------------------------
  1 | John Doe    | john.doe@example.com    |  25 | 2026-07-21 12:22:47.781128
  2 | Jane Smith  | jane.smith@example.com  |  30 | 2026-07-21 12:22:47.781128
  3 | Bob Johnson | bob.johnson@example.com |  35 | 2026-07-21 12:22:47.781128
(3 rows)

```
