/*
Rewrite the Section 6.4 three-table join in the old comma style with a WHERE clause, then rewrite the Section 6.1 comma join in ANSI JOIN ... ON style.
Attach a screenshot of both queries and their output, and write one sentence on why ANSI style is safer.
*/


SELECT
    s.name,
    w.ward_name,
    n.shift
FROM staff s, nurse n, ward w
WHERE n.staff_id = s.staff_id
  AND w.ward_id = n.ward_id
ORDER BY s.name;

SELECT
    s.name,
    d.specialty
FROM staff s
JOIN doctor d
    ON s.staff_id = d.staff_id
ORDER BY s.name;
