/*
4: List the staff hired after 1 January 2021 using TO_DATE (or equivalent), and convert the text '1,250.50' into a number. Attach a screenshot of both queries and their output.
*/

SELECT *
FROM staff
WHERE hire_date > STR_TO_DATE('2021-01-01', '%Y-%m-%d');

SELECT CAST(REPLACE('1,250.50', ',', '') AS DECIMAL(10, 2)) AS Converted_Number;
