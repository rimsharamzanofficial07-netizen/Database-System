/*
7: Show name, a title prefix using DECODE (Dr., Nr., Tech) and a salary band using CASE (Low below 60000, Mid below 150000, otherwise High).
On MySQL or SQL Server use CASE for both. Attach a screenshot of the query and its output.
*/

SELECT
    name,
    CASE staff_type
        WHEN 'DOCTOR' THEN 'Dr.'
        WHEN 'NURSE' THEN 'Nr.'
        WHEN 'TECH' THEN 'Tech'
    END AS title_prefix,
    CASE
        WHEN salary < 60000 THEN 'Low'
        WHEN salary < 150000 THEN 'Mid'
        ELSE 'High'
    END AS salary_band
FROM staff;
