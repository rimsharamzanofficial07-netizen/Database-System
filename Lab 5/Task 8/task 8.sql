/*
8: Join staff with doctor and show name, specialty and the licence number, replacing a missing licence with 'Pending'. Attach a screenshot of the query and its output.
*/

SELECT
    s.name,
    d.specialty,
    COALESCE(d.license_no, 'Pending') AS license_no
FROM staff s
INNER JOIN doctor d
    ON s.staff_id = d.staff_id;
