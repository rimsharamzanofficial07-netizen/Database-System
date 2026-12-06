/*
Remove the join condition from the query in Section 6.2 (use a comma join without WHERE, or CROSS JOIN). 
Record the row count, then explain in two sentences how a missing join condition can go unnoticed in a large production report.
*/


SELECT
    s.staff_id,
    s.name,
    d.specialty,
    d.consultation_fee
FROM staff s
CROSS JOIN doctor d;

SELECT
    COUNT(*) AS total_rows
FROM staff s
CROSS JOIN doctor d;
