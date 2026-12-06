/*
8: Use a RIGHT JOIN to list every ward with the nurse staff_id assigned to it. 
On Oracle or SQL Server also run a FULL JOIN version; on MySQL write the UNION equivalent from Appendix A.
Attach a screenshot of the queries and their output.
*/


SELECT
    w.ward_id,
    w.ward_name,
    n.staff_id
FROM nurse n
RIGHT JOIN ward w
    ON n.ward_id = w.ward_id
ORDER BY w.ward_id;

SELECT
    w.ward_id,
    w.ward_name,
    n.staff_id
FROM ward w
LEFT JOIN nurse n
    ON w.ward_id = n.ward_id

UNION

SELECT
    w.ward_id,
    w.ward_name,
    n.staff_id
FROM nurse n
LEFT JOIN ward w
    ON w.ward_id = n.ward_id
WHERE w.ward_id IS NULL
ORDER BY ward_id;
