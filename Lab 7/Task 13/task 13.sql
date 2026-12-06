/*
Show the number of bills and the total amount for each month (use the syntax for your platform from Appendix A), 
and keep only the months with a total above 100000. State which month is removed and why. Attach a screenshot of the query and its output.
*/


SELECT
    DATE_FORMAT(bill_date, '%Y-%m') AS bill_month,
    COUNT(*) AS bills,
    SUM(amount) AS total
FROM bill
GROUP BY DATE_FORMAT(bill_date, '%Y-%m')
HAVING SUM(amount) > 100000
ORDER BY bill_month;
