/*
6: Use a non-equijoin with BETWEEN to display each staff member's name, salary and salary grade. Attach a screenshot of the query and its output.
*/


SELECT
    s.name,
    s.salary,
    sg.grade
FROM staff s
JOIN salary_grade sg
    ON s.salary BETWEEN sg.low_sal AND sg.high_sal
ORDER BY s.staff_id;
