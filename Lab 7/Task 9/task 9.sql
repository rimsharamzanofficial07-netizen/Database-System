/*
Task 9: Use the salary grade non-equijoin to show, for each grade, the number of staff, total salary and average salary (Section 6.9). 
Then show the supervisors who have more than one staff member (Section 6.10). Attach a screenshot of both queries and their output.
*/


SELECT
    g.grade,
    COUNT(*) AS staff,
    SUM(s.salary) AS total_salary,
    AVG(s.salary) AS avg_salary
FROM staff s
JOIN salary_grade g
    ON s.salary BETWEEN g.low_sal AND g.high_sal
GROUP BY g.grade
ORDER BY g.grade;

SELECT
    supervisor_id,
    COUNT(*) AS staff,
    SUM(salary) AS total_salary,
    AVG(salary) AS avg_salary
FROM staff
GROUP BY supervisor_id
HAVING COUNT(*) > 1
ORDER BY supervisor_id;
