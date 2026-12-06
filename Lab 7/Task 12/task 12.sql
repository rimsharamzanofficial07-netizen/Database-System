/*
Using the student, course and enrollment tables from Lab 5, write one query that counts the enrolled students for every course,
including courses with no students (LEFT JOIN with COUNT of a column), and another that lists only the courses with at least 2 students.
Attach a screenshot of the queries and their output.
*/


SELECT
    c.course_id,
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_id;

SELECT
    c.course_id,
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) >= 2
ORDER BY c.course_id;
