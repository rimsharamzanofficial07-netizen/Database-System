/*
5: Display the number of bills and the total amount for each ward, then for each doctor with the doctor name (Section 6.4 and 6.5). Attach a screenshot of both queries and their output, and confirm that the totals add up to 339000.
*/


SELECT
    ward_id,
    COUNT(*) AS bills,
    SUM(amount) AS total
FROM bill
GROUP BY ward_id
ORDER BY ward_id;

SELECT
    s.staff_id,
    s.name,
    COUNT(*) AS bills,
    SUM(b.amount) AS total
FROM bill b
JOIN staff s
    ON s.staff_id = b.staff_id
GROUP BY s.staff_id, s.name
ORDER BY s.staff_id;
