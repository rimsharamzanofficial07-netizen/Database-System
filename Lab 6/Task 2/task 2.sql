/*
2: Run the three verification queries in Section 5.3. Attach a screenshot of the queries and their output.
*/


USE HOSPITALDB;

SELECT * FROM ward;

SELECT * FROM salary_grade;

SELECT staff_id, name, supervisor_id
FROM staff;
