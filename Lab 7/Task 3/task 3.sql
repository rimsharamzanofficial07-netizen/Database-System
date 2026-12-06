/*
3: Write one query that shows the number of bills, the total, the average, the lowest and the highest amount (Section 6.1). 
Attach a screenshot, and write the total you expect from adding the amounts by hand.
*/


SELECT
    COUNT(*) AS bills,
    SUM(amount) AS total,
    ROUND(AVG(amount), 2) AS average,
    MIN(amount) AS lowest,
    MAX(amount) AS highest
FROM bill;
