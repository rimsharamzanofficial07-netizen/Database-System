/*
Business rule BR2 says every staff member is exactly one of Doctor, Nurse or Technician.
Write a query using LEFT JOINs to all three subtype tables that finds staff who appear in none of them. State how many rows you expect and why. 
Attach a screenshot of the query and its output.
*/


SELECT
    s.staff_id,
    s.name,
    s.staff_type
FROM staff s
LEFT JOIN doctor d
    ON s.staff_id = d.staff_id
LEFT JOIN nurse n
    ON s.staff_id = n.staff_id
LEFT JOIN technician t
    ON s.staff_id = t.staff_id
WHERE d.staff_id IS NULL
  AND n.staff_id IS NULL
  AND t.staff_id IS NULL
ORDER BY s.staff_id;
