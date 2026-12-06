/*
Write a query on your enrollment tables that shows student name, course title, the enrolment date formatted as DD-Mon-YYYY, the grade with NVL (or equivalent) showing 'Pending' when it is NULL, and a CASE remark of 'Pass', 'Fail' or 'Awaiting result'. Attach a screenshot of the query and its output.
*/

USE UniversityDB;

SELECT
    s.student_name,
    c.course_name,
    DATE_FORMAT(e.enrollment_date, '%d-%b-%Y') AS enrollment_date,
    COALESCE(e.grade, 'Pending') AS grade,
    CASE
        WHEN e.grade IS NULL THEN 'Awaiting result'
        WHEN e.grade IN ('A', 'B', 'C') THEN 'Pass'
        ELSE 'Fail'
    END AS remark
FROM Enrollment e
INNER JOIN Student s
    ON e.student_id = s.student_id
INNER JOIN Course c
    ON e.course_id = c.course_id;
