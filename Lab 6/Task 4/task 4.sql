/*
4: Using ANSI JOIN ... ON, display staff_id, name, specialty and consultation_fee for all doctors. Attach a screenshot of the query and its output.
*/


SELECT
    s.staff_id,
    s.name,
    d.specialty,
    d.consultation_fee
FROM staff s
INNER JOIN doctor d
    ON s.staff_id = d.staff_id;
