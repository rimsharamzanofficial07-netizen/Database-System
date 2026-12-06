/*
Rewrite the DECODE expression of Task 7 as a CASE expression, then write a CASE expression that cannot be written with DECODE. Attach a screenshot of both queries and their output, and explain in one sentence why DECODE cannot test a range.
*/


SELECT
    CASE staff_type
        WHEN 'DOCTOR' THEN 'Dr.'
        WHEN 'NURSE' THEN 'Nr.'
        WHEN 'TECH' THEN 'Tech'
    END AS title_prefix
FROM staff;

SELECT
    CASE
        WHEN 45000 < 60000 THEN 'Low'
        WHEN 45000 < 150000 THEN 'Mid'
        ELSE 'High'
    END AS salary_band;
