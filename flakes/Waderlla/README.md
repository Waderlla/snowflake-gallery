# Frost fern

![Snowflake generated from a SQL query result](flake.svg)

**Idea:** I wanted long, calm branches with a crystal every few steps.

**SQL decision:** CASE on length picks which rows get a wider angle and a crystal.

SQL techniques: SELECT · ORDER BY · 3× CASE.

## The arm up close

![One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

- One branch = one result row, repeated on all 6 arms.
- Position on the arm ← `position`
- Branch length ← `length`
- Angle ← `CASE WHEN length > 25 THEN 60 ELSE 40 END`
- Thickness ← `CASE WHEN position < 50 THEN 3 ELSE 1.5 END`
- Crystal at the tip ← `CASE WHEN length > 25 THEN 4 ELSE 1 END`

Shape: 6 arms · 8 branches per arm · average angle 50° · 8 crystals.

## Query

```sql
SELECT position,
       length,
       CASE WHEN length > 25 THEN 60 ELSE 40 END AS angle,
       CASE WHEN position < 50 THEN 3 ELSE 1.5 END AS thickness,
       CASE WHEN length > 25 THEN 4 ELSE 1 END AS size
FROM branches
ORDER BY position;
```

## Result

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 14 | 21 | 40 | 3 | 1 |
| 24 | 27 | 60 | 3 | 4 |
| 36 | 27 | 60 | 3 | 4 |
| 43 | 42 | 60 | 3 | 4 |
| 55 | 27 | 60 | 1.5 | 4 |
| 65 | 25 | 40 | 1.5 | 1 |
| 74 | 19 | 40 | 1.5 | 1 |
| 86 | 9 | 40 | 1.5 | 1 |

## Input data

`data.sql` creates the three crystal tables (`crystal`, `branches`, `crystals`) exactly as they were for this flake.
Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

To reproduce the result with [SQLite](https://sqlite.org/):

```bash
sqlite3 flake.db < data.sql
sqlite3 -header -column flake.db < flake.sql
```

---

Grown in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) for the [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery) gallery.
