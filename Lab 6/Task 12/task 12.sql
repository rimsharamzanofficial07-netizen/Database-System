/*
Using the student, course and enrollment tables from Lab 5, write one query that lists every student with their courses (including students with no enrolment) and another that lists every course with its students (including courses with no students). Attach a screenshot of the queries and their output.
*/


SELECT
    s.student_id,
    s.student_name,
    c.course_id,
    c.course_name
FROM student s
LEFT JOIN enrollment e
    ON e.student_id = s.student_id
LEFT JOIN course c
    ON c.course_id = e.course_id
ORDER BY s.student_id, c.course_id;

SELECT
    c.course_id,
    c.course_name,
    s.student_id,
    s.student_name
FROM course c
LEFT JOIN enrollment e
    ON e.course_id = c.course_id
LEFT JOIN student s
    ON s.student_id = e.student_id
ORDER BY c.course_id, s.student_id;
