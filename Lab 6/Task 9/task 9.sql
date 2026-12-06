/*
9: Write a self join that shows each staff member with the name of their supervisor, keeping staff who have no supervisor.
Attach a screenshot of the query and its output.
*/

SELECT
    s.name AS staff_name,
    sup.name AS supervisor_name
FROM staff s
LEFT JOIN staff sup
    ON s.supervisor_id = sup.staff_id
ORDER BY s.staff_id;
