/*
For each supervisor name, show how many technicians report to them and the average salary of those technicians (technician table plus a self join on staff). 
Attach a screenshot of the query and its output.
*/


SELECT
    sup.staff_id,
    sup.name AS supervisor_name,
    COUNT(t.staff_id) AS total_technicians,
    AVG(tech.salary) AS average_salary
FROM technician t
JOIN staff tech
    ON t.staff_id = tech.staff_id
JOIN staff sup
    ON tech.supervisor_id = sup.staff_id
GROUP BY sup.staff_id, sup.name
ORDER BY sup.staff_id;
