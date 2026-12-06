/*
8: Display each ward name with its number of bills and total (ordered by total, highest first), 
then each ward name with its number of nurses using a LEFT JOIN and COUNT of a nurse column. Attach a screenshot of both queries and their output.
*/

SELECT
    w.ward_name,
    COUNT(*) AS bills,
    SUM(b.amount) AS total
FROM bill b
JOIN ward w
    ON w.ward_id = b.ward_id
GROUP BY w.ward_name
ORDER BY total DESC;

SELECT
    w.ward_name,
    COUNT(n.staff_id) AS nurses
FROM ward w
LEFT JOIN nurse n
    ON n.ward_id = w.ward_id
GROUP BY w.ward_name
ORDER BY w.ward_name;
