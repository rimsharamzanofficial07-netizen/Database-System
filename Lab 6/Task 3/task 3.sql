/*
3: Run the comma join without a condition from Section 6.1 and record the row count. Then add the join condition and run it again. Attach a screenshot of both queries, and write one sentence explaining why the first query returned that many rows.
*/


USE HOSPITALDB;

SELECT s.name, d.license_no
FROM staff s, doctor d;

SELECT s.name, d.license_no
FROM staff s, doctor d
WHERE s.staff_id = d.staff_id;
