/*
5: Join staff, nurse and ward to display nurse name, ward name and shift. Attach a screenshot of the query and its output.
*/

SELECT
    s.name,
    w.ward_name,
    n.shift
FROM staff s
JOIN nurse n
    ON n.staff_id = s.staff_id
JOIN ward w
    ON w.ward_id = n.ward_id
ORDER BY s.name;
