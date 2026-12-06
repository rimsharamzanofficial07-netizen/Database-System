/*
Write queries that convert the text '15-03-2026' to a date and display it as DD-MON-YYYY, and convert '3,400.50' to a number and add 100 to it. Attach a screenshot of the queries and their output.
*/


SELECT DATE_FORMAT(
    STR_TO_DATE('15-03-2026', '%d-%m-%Y'),
    '%d-%b-%Y'
) AS formatted_date;

-- Convert text to number and add 100
SELECT CAST(
    REPLACE('3,400.50', ',', '') AS DECIMAL(10,2)
) + 100 AS total;
