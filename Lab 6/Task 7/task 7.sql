/*
7: Use a LEFT JOIN to list all staff with their specialty, then write the anti-join that lists only the staff who have no doctor record. Attach a screenshot of both queries and their output.
*/


SELECT
    s.staff_id,
    s.name,
    d.specialty
FROM staff s
LEFT JOIN doctor d
    ON s.staff_id = d.staff_id
ORDER BY s.staff_id;

SELECT
    s.staff_id,
    s.name,
    d.specialty
FROM staff s
LEFT JOIN doctor d
    ON s.staff_id = d.staff_id
WHERE d.staff_id IS NULL
ORDER BY s.staff_id;
