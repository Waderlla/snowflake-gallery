SELECT position,
       length,
       CASE WHEN length > 25 THEN 60 ELSE 40 END AS angle,
       CASE WHEN position < 50 THEN 3 ELSE 1.5 END AS thickness,
       CASE WHEN length > 25 THEN 4 ELSE 1 END AS size
FROM branches
ORDER BY position;
