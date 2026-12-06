/*
Display each technician's name, lab_area and shift together with the name of their supervisor (technician table plus a self join on staff). Attach a screenshot of the query and its output.
*/


SELECT
    s.name AS technician_name,
    t.lab_area,
    t.shift,
    sup.name AS supervisor_name
FROM technician t
JOIN staff s
    ON t.staff_id = s.staff_id
LEFT JOIN staff sup
    ON s.supervisor_id = sup.staff_id
ORDER BY s.staff_id;
